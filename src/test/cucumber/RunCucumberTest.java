package com.example.cucumber;

import org.junit.platform.suite.api.*;

@Suite
@IncludeEngines("cucumber")
@SelectClasspathResource("features")
@ConfigurationParameter(key = "cucumber.glue", value = "com.example.cucumber")
@ConfigurationParameter(key = "cucumber.plugin", value = "pretty")
public class RunCucumberTest {
}