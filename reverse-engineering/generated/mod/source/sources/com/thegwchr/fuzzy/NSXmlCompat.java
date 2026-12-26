package com.thegwchr.fuzzy;

import java.io.IOException;
import java.io.StringReader;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.Locale;
import javax.xml.parsers.DocumentBuilder;
import javax.xml.parsers.DocumentBuilderFactory;
import org.w3c.dom.Document;
import org.xml.sax.InputSource;

/* loaded from: classes9.dex */
public final class NSXmlCompat {
    public static Document parse(Path path) {
        if (Files.size(path) <= 8388608) {
            byte[] readAllBytes = Files.readAllBytes(path);
            if (readAllBytes.length <= 8388608) {
                String str = new String(readAllBytes, StandardCharsets.UTF_8);
                if (str.indexOf(0) < 0) {
                    String upperCase = str.toUpperCase(Locale.ROOT);
                    if (!upperCase.contains("<!DOCTYPE") && !upperCase.contains("<!ENTITY") && str.length() > 0) {
                        if (str.charAt(0) == 65279) {
                            str = str.substring(1);
                        }
                        DocumentBuilderFactory newInstance = DocumentBuilderFactory.newInstance();
                        newInstance.setExpandEntityReferences(false);
                        DocumentBuilder newDocumentBuilder = newInstance.newDocumentBuilder();
                        newDocumentBuilder.setEntityResolver(new NSDlcStore$$ExternalSyntheticLambda1());
                        return newDocumentBuilder.parse(new InputSource(new StringReader(str)));
                    }
                }
            }
        }
        throw new IOException("Unsafe or oversized metadata XML");
    }
}
