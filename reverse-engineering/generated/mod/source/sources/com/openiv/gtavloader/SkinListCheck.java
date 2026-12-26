package com.openiv.gtavloader;

import com.openiv.gtavloader.SkinListStore;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.LinkOption;
import java.nio.file.OpenOption;
import java.nio.file.Path;
import java.nio.file.attribute.FileAttribute;
import java.util.ArrayList;
import java.util.List;
import java.util.stream.Stream;

/* loaded from: classes3.dex */
class SkinListCheck {
    SkinListCheck() {
    }

    public static void main(String[] strArr) throws Exception {
        Path createTempDirectory = Files.createTempDirectory("skinlist-check-", new FileAttribute[0]);
        Path resolve = createTempDirectory.resolve("files/game/custom_skins.txt");
        SkinListStore skinListStore = new SkinListStore(resolve);
        List<String> read = skinListStore.read();
        check(read.isEmpty() && !Files.exists(resolve, new LinkOption[0]), "empty install");
        check(skinListStore.save(read, List.of("Chó Chop:a_c_chop", "MP:mp_m_freemode_01")), "add");
        List<String> read2 = skinListStore.read();
        check(read2.size() == 2, "persistent reload");
        SkinListStore.Entry parse = SkinListStore.parse(read2.get(0));
        check(parse.name.equals("Chó Chop") && parse.model.equals("a_c_chop"), "UTF-8 and model code");
        check(SkinListStore.parse("Model\tMP_M_FREEMODE_01").model.equals("mp_m_freemode_01"), "tab");
        check(SkinListStore.parse("0xDEADBEEF").model.equals("0xdeadbeef"), "raw model hash");
        check(SkinListStore.parse("# comment") == null, "comment");
        check(SkinListStore.parse("Name:a_c_chop other") == null, "invalid command token");
        ArrayList arrayList = new ArrayList(read2);
        arrayList.remove(0);
        check(skinListStore.save(read2, arrayList) && skinListStore.read().equals(arrayList), "remove");
        Files.writeString(resolve, "\ufeff# manual change\nplayer_zero\n", StandardCharsets.UTF_8, new OpenOption[0]);
        check(!skinListStore.save(arrayList, List.of("Other:a_c_cat_01")), "preserve external changes");
        List<String> read3 = skinListStore.read();
        check(read3.equals(List.of("# manual change", "player_zero")), "BOM and manual file");
        check(skinListStore.save(read3, List.of(read3.get(0))) && skinListStore.read().size() == 1, "delete last entry");
        try {
            Stream<Path> list = Files.list(resolve.getParent());
            try {
                check(list.count() == 1, "clean up temporary writes");
                if (list != null) {
                    list.close();
                }
                Files.delete(resolve);
                Files.delete(resolve.getParent());
                Files.delete(resolve.getParent().getParent());
                Files.delete(createTempDirectory);
                System.out.println("Skin list add, reload, remove, import formats and file conflict checks passed.");
            } finally {
            }
        } finally {
        }
    }

    static void check(boolean z, String str) {
        if (!z) {
            throw new AssertionError(str);
        }
    }
}
