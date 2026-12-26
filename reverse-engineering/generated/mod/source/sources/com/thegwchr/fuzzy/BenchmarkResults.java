package com.thegwchr.fuzzy;

import java.io.BufferedReader;
import java.io.File;
import java.io.FileReader;
import java.io.IOException;
import java.text.DateFormat;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.Date;
import java.util.Iterator;
import java.util.List;

/* loaded from: classes.dex */
final class BenchmarkResults {
    final File file;
    final List<Pass> passes = new ArrayList();
    String display = "";

    static final class Pass {
        float avg;
        int index;
        float max;
        float min;
        String at60 = "?";
        String at30 = "?";
        int p99 = -1;

        Pass() {
        }
    }

    private BenchmarkResults(File file) {
        this.file = file;
    }

    private static float parseFloat(String str) {
        try {
            return Float.parseFloat(str.trim());
        } catch (NumberFormatException unused) {
            return 0.0f;
        }
    }

    private static int parseInt(String str) {
        try {
            return Integer.parseInt(str.trim());
        } catch (NumberFormatException unused) {
            return 0;
        }
    }

    private static Pass pass(BenchmarkResults benchmarkResults, int i) {
        for (Pass pass : benchmarkResults.passes) {
            if (pass.index == i) {
                return pass;
            }
        }
        Pass pass2 = new Pass();
        pass2.index = i;
        benchmarkResults.passes.add(pass2);
        return pass2;
    }

    /* JADX WARN: Finally extract failed */
    static BenchmarkResults read(File file) {
        BenchmarkResults benchmarkResults = new BenchmarkResults(file);
        try {
            BufferedReader bufferedReader = new BufferedReader(new FileReader(file));
            Pass pass = null;
            while (true) {
                String str = "";
                while (true) {
                    try {
                        String readLine = bufferedReader.readLine();
                        if (readLine == null) {
                            bufferedReader.close();
                            return benchmarkResults;
                        }
                        String trim = readLine.trim();
                        if (trim.startsWith("Frames Per Second")) {
                            str = "fps";
                        } else if (trim.startsWith("Time in milliseconds")) {
                            str = "ms";
                        } else if (trim.startsWith("Frames under 16ms")) {
                            str = "60";
                        } else if (trim.startsWith("Frames under 33ms")) {
                            str = "30";
                        } else if (trim.startsWith("Percentiles in ms for pass")) {
                            pass = pass(benchmarkResults, parseInt(trim.substring(trim.lastIndexOf(32) + 1)));
                            str = "pct";
                        } else if (trim.startsWith("Display:")) {
                            benchmarkResults.display = trim;
                        } else {
                            if (trim.startsWith("===")) {
                                break;
                            }
                            if (str.equals("fps") && trim.startsWith("Pass ")) {
                                String[] split = trim.substring(5).split(",");
                                if (split.length >= 4) {
                                    Pass pass2 = pass(benchmarkResults, parseInt(split[0]));
                                    pass2.min = parseFloat(split[1]);
                                    pass2.max = parseFloat(split[2]);
                                    pass2.avg = parseFloat(split[3]);
                                }
                            } else if ((str.equals("60") || str.equals("30")) && trim.startsWith("Pass ")) {
                                int indexOf = trim.indexOf(58);
                                int indexOf2 = trim.indexOf(40);
                                int indexOf3 = trim.indexOf(41);
                                if (indexOf > 5 && indexOf2 > 0 && indexOf3 > indexOf2) {
                                    Pass pass3 = pass(benchmarkResults, parseInt(trim.substring(5, indexOf)));
                                    String str2 = Math.round(parseFloat(trim.substring(indexOf2 + 1, indexOf3).replace("%", ""))) + "%";
                                    if (str.equals("60")) {
                                        pass3.at60 = str2;
                                    } else {
                                        pass3.at30 = str2;
                                    }
                                }
                            } else if (str.equals("pct") && pass != null && trim.startsWith("99%")) {
                                pass.p99 = Math.round(parseFloat(trim.substring(trim.indexOf(44) + 1)));
                            }
                        }
                    } catch (Throwable th) {
                        try {
                            bufferedReader.close();
                        } catch (Throwable th2) {
                            th.addSuppressed(th2);
                        }
                        throw th;
                    }
                }
            }
        } catch (IOException unused) {
            return benchmarkResults;
        }
    }

    static List<File> runs(File file) {
        File[] listFiles = file == null ? null : file.listFiles();
        ArrayList arrayList = new ArrayList();
        if (listFiles != null) {
            for (File file2 : listFiles) {
                if (file2.getName().startsWith("Benchmark-") && file2.getName().endsWith(".txt")) {
                    arrayList.add(file2);
                }
            }
        }
        Collections.sort(arrayList, new Comparator<File>() { // from class: com.thegwchr.fuzzy.BenchmarkResults.1
            @Override // java.util.Comparator
            public int compare(File file3, File file4) {
                return Long.compare(file4.lastModified(), file3.lastModified());
            }
        });
        return arrayList;
    }

    float averageFps() {
        if (this.passes.isEmpty()) {
            return -1.0f;
        }
        Iterator<Pass> it = this.passes.iterator();
        float f = 0.0f;
        while (it.hasNext()) {
            f += it.next().avg;
        }
        return f / this.passes.size();
    }

    String details() {
        StringBuilder sb = new StringBuilder();
        for (Pass pass : this.passes) {
            if (sb.length() > 0) {
                sb.append('\n');
            }
            sb.append(NSLauncherID.f(Tr.RESULT_PASS, Integer.valueOf(pass.index + 1), Float.valueOf(pass.avg), Float.valueOf(pass.min), Float.valueOf(pass.max)));
            sb.append('\n');
            sb.append(NSLauncherID.f(Tr.RESULT_FRAMES, pass.at60, pass.at30, Integer.valueOf(Math.max(pass.p99, 0))));
        }
        if (!this.display.isEmpty()) {
            sb.append(sb.length() > 0 ? "\n\n" : "");
            sb.append(this.display);
        }
        return sb.toString();
    }

    String when() {
        return DateFormat.getDateTimeInstance(2, 3).format(new Date(this.file.lastModified()));
    }
}
