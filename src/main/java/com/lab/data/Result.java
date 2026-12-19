package com.lab.data;

public class Result {

    private String error;

    public Result() { }

    public Result(String error) {
        this.error = error;
    }

    public boolean isSuccess() { return error == null; }
    public String getError() { return error; }
}
