package com.lab.strategy;

class TextMatch {

    static boolean contains(String text, String part) {
        return text != null && text.toLowerCase().contains(part.toLowerCase());
    }
}
