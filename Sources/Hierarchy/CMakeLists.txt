cmake_minimum_required(VERSION 3.30)
project(Hierarchy)

add_library(${PROJECT_NAME}
    Guid.swift
    Realtime.swift
    Upstream.swift
    System.swift
    Managed.swift
)
