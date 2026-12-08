;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;; 
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;; 
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;; 
;;;; Created By: Travis Berthelot
;;;;  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.logic.communication.java.vm.stats

(defclass JvmStatisticsData (JObject)
  ())

(defvar JvmStatisticsData.jcell_JVM_STATISTICS :jnone)
(defun JvmStatisticsData.jstatic_JVM_STATISTICS ()
  (when (eq JvmStatisticsData.jcell_JVM_STATISTICS :jnone) (setq JvmStatisticsData.jcell_JVM_STATISTICS nil) (setq JvmStatisticsData.jcell_JVM_STATISTICS "JVM_STATISTICS_"))
  JvmStatisticsData.jcell_JVM_STATISTICS)
(defun JvmStatisticsData.jset_JVM_STATISTICS (value) (setq JvmStatisticsData.jcell_JVM_STATISTICS value))
(gv-define-simple-setter JvmStatisticsData.jstatic_JVM_STATISTICS JvmStatisticsData.jset_JVM_STATISTICS)

(defvar JvmStatisticsData.jcell_NAME :jnone)
(defun JvmStatisticsData.jstatic_NAME ()
  (when (eq JvmStatisticsData.jcell_NAME :jnone) (setq JvmStatisticsData.jcell_NAME nil) (setq JvmStatisticsData.jcell_NAME (JR.concat (JvmStatisticsData.jstatic_JVM_STATISTICS) "NAME")))
  JvmStatisticsData.jcell_NAME)
(defun JvmStatisticsData.jset_NAME (value) (setq JvmStatisticsData.jcell_NAME value))
(gv-define-simple-setter JvmStatisticsData.jstatic_NAME JvmStatisticsData.jset_NAME)

(defvar JvmStatisticsData.jcell_TOTAL_MEMORY_BYTES :jnone)
(defun JvmStatisticsData.jstatic_TOTAL_MEMORY_BYTES ()
  (when (eq JvmStatisticsData.jcell_TOTAL_MEMORY_BYTES :jnone) (setq JvmStatisticsData.jcell_TOTAL_MEMORY_BYTES nil) (setq JvmStatisticsData.jcell_TOTAL_MEMORY_BYTES (JR.concat (JvmStatisticsData.jstatic_JVM_STATISTICS) "TOTAL_MEMORY_BYTES")))
  JvmStatisticsData.jcell_TOTAL_MEMORY_BYTES)
(defun JvmStatisticsData.jset_TOTAL_MEMORY_BYTES (value) (setq JvmStatisticsData.jcell_TOTAL_MEMORY_BYTES value))
(gv-define-simple-setter JvmStatisticsData.jstatic_TOTAL_MEMORY_BYTES JvmStatisticsData.jset_TOTAL_MEMORY_BYTES)

(defvar JvmStatisticsData.jcell_TOTAL_MEMORY_KILOBYTES :jnone)
(defun JvmStatisticsData.jstatic_TOTAL_MEMORY_KILOBYTES ()
  (when (eq JvmStatisticsData.jcell_TOTAL_MEMORY_KILOBYTES :jnone) (setq JvmStatisticsData.jcell_TOTAL_MEMORY_KILOBYTES nil) (setq JvmStatisticsData.jcell_TOTAL_MEMORY_KILOBYTES (JR.concat (JvmStatisticsData.jstatic_JVM_STATISTICS) "TOTAL_MEMORY_KILOBYTES")))
  JvmStatisticsData.jcell_TOTAL_MEMORY_KILOBYTES)
(defun JvmStatisticsData.jset_TOTAL_MEMORY_KILOBYTES (value) (setq JvmStatisticsData.jcell_TOTAL_MEMORY_KILOBYTES value))
(gv-define-simple-setter JvmStatisticsData.jstatic_TOTAL_MEMORY_KILOBYTES JvmStatisticsData.jset_TOTAL_MEMORY_KILOBYTES)

(defvar JvmStatisticsData.jcell_TOTAL_MEMORY_MEGABYTES :jnone)
(defun JvmStatisticsData.jstatic_TOTAL_MEMORY_MEGABYTES ()
  (when (eq JvmStatisticsData.jcell_TOTAL_MEMORY_MEGABYTES :jnone) (setq JvmStatisticsData.jcell_TOTAL_MEMORY_MEGABYTES nil) (setq JvmStatisticsData.jcell_TOTAL_MEMORY_MEGABYTES (JR.concat (JvmStatisticsData.jstatic_JVM_STATISTICS) "TOTAL_MEMORY_MEGABYTES")))
  JvmStatisticsData.jcell_TOTAL_MEMORY_MEGABYTES)
(defun JvmStatisticsData.jset_TOTAL_MEMORY_MEGABYTES (value) (setq JvmStatisticsData.jcell_TOTAL_MEMORY_MEGABYTES value))
(gv-define-simple-setter JvmStatisticsData.jstatic_TOTAL_MEMORY_MEGABYTES JvmStatisticsData.jset_TOTAL_MEMORY_MEGABYTES)

(defvar JvmStatisticsData.jcell_FREE_MEMORY_BYTES :jnone)
(defun JvmStatisticsData.jstatic_FREE_MEMORY_BYTES ()
  (when (eq JvmStatisticsData.jcell_FREE_MEMORY_BYTES :jnone) (setq JvmStatisticsData.jcell_FREE_MEMORY_BYTES nil) (setq JvmStatisticsData.jcell_FREE_MEMORY_BYTES (JR.concat (JvmStatisticsData.jstatic_JVM_STATISTICS) "FREE_MEMORY_BYTES")))
  JvmStatisticsData.jcell_FREE_MEMORY_BYTES)
(defun JvmStatisticsData.jset_FREE_MEMORY_BYTES (value) (setq JvmStatisticsData.jcell_FREE_MEMORY_BYTES value))
(gv-define-simple-setter JvmStatisticsData.jstatic_FREE_MEMORY_BYTES JvmStatisticsData.jset_FREE_MEMORY_BYTES)

(defvar JvmStatisticsData.jcell_FREE_MEMORY_KILOBYTES :jnone)
(defun JvmStatisticsData.jstatic_FREE_MEMORY_KILOBYTES ()
  (when (eq JvmStatisticsData.jcell_FREE_MEMORY_KILOBYTES :jnone) (setq JvmStatisticsData.jcell_FREE_MEMORY_KILOBYTES nil) (setq JvmStatisticsData.jcell_FREE_MEMORY_KILOBYTES (JR.concat (JvmStatisticsData.jstatic_JVM_STATISTICS) "FREE_MEMORY_KILOBYTES")))
  JvmStatisticsData.jcell_FREE_MEMORY_KILOBYTES)
(defun JvmStatisticsData.jset_FREE_MEMORY_KILOBYTES (value) (setq JvmStatisticsData.jcell_FREE_MEMORY_KILOBYTES value))
(gv-define-simple-setter JvmStatisticsData.jstatic_FREE_MEMORY_KILOBYTES JvmStatisticsData.jset_FREE_MEMORY_KILOBYTES)

(defvar JvmStatisticsData.jcell_FREE_MEMORY_MEGABYTES :jnone)
(defun JvmStatisticsData.jstatic_FREE_MEMORY_MEGABYTES ()
  (when (eq JvmStatisticsData.jcell_FREE_MEMORY_MEGABYTES :jnone) (setq JvmStatisticsData.jcell_FREE_MEMORY_MEGABYTES nil) (setq JvmStatisticsData.jcell_FREE_MEMORY_MEGABYTES (JR.concat (JvmStatisticsData.jstatic_JVM_STATISTICS) "FREE_MEMORY_MEGABYTES")))
  JvmStatisticsData.jcell_FREE_MEMORY_MEGABYTES)
(defun JvmStatisticsData.jset_FREE_MEMORY_MEGABYTES (value) (setq JvmStatisticsData.jcell_FREE_MEMORY_MEGABYTES value))
(gv-define-simple-setter JvmStatisticsData.jstatic_FREE_MEMORY_MEGABYTES JvmStatisticsData.jset_FREE_MEMORY_MEGABYTES)

(defvar JvmStatisticsData.jcell_MAX_MEMORY_BYTES :jnone)
(defun JvmStatisticsData.jstatic_MAX_MEMORY_BYTES ()
  (when (eq JvmStatisticsData.jcell_MAX_MEMORY_BYTES :jnone) (setq JvmStatisticsData.jcell_MAX_MEMORY_BYTES nil) (setq JvmStatisticsData.jcell_MAX_MEMORY_BYTES (JR.concat (JvmStatisticsData.jstatic_JVM_STATISTICS) "MAX_MEMORY_BYTES")))
  JvmStatisticsData.jcell_MAX_MEMORY_BYTES)
(defun JvmStatisticsData.jset_MAX_MEMORY_BYTES (value) (setq JvmStatisticsData.jcell_MAX_MEMORY_BYTES value))
(gv-define-simple-setter JvmStatisticsData.jstatic_MAX_MEMORY_BYTES JvmStatisticsData.jset_MAX_MEMORY_BYTES)

(defvar JvmStatisticsData.jcell_MAX_MEMORY_KILOBYTES :jnone)
(defun JvmStatisticsData.jstatic_MAX_MEMORY_KILOBYTES ()
  (when (eq JvmStatisticsData.jcell_MAX_MEMORY_KILOBYTES :jnone) (setq JvmStatisticsData.jcell_MAX_MEMORY_KILOBYTES nil) (setq JvmStatisticsData.jcell_MAX_MEMORY_KILOBYTES (JR.concat (JvmStatisticsData.jstatic_JVM_STATISTICS) "MAX_MEMORY_KILOBYTES")))
  JvmStatisticsData.jcell_MAX_MEMORY_KILOBYTES)
(defun JvmStatisticsData.jset_MAX_MEMORY_KILOBYTES (value) (setq JvmStatisticsData.jcell_MAX_MEMORY_KILOBYTES value))
(gv-define-simple-setter JvmStatisticsData.jstatic_MAX_MEMORY_KILOBYTES JvmStatisticsData.jset_MAX_MEMORY_KILOBYTES)

(defvar JvmStatisticsData.jcell_MAX_MEMORY_MEGABYTES :jnone)
(defun JvmStatisticsData.jstatic_MAX_MEMORY_MEGABYTES ()
  (when (eq JvmStatisticsData.jcell_MAX_MEMORY_MEGABYTES :jnone) (setq JvmStatisticsData.jcell_MAX_MEMORY_MEGABYTES nil) (setq JvmStatisticsData.jcell_MAX_MEMORY_MEGABYTES (JR.concat (JvmStatisticsData.jstatic_JVM_STATISTICS) "MAX_MEMORY_MEGABYTES")))
  JvmStatisticsData.jcell_MAX_MEMORY_MEGABYTES)
(defun JvmStatisticsData.jset_MAX_MEMORY_MEGABYTES (value) (setq JvmStatisticsData.jcell_MAX_MEMORY_MEGABYTES value))
(gv-define-simple-setter JvmStatisticsData.jstatic_MAX_MEMORY_MEGABYTES JvmStatisticsData.jset_MAX_MEMORY_MEGABYTES)

(defvar JvmStatisticsData.jcell_NUMBER_OF_THREADS :jnone)
(defun JvmStatisticsData.jstatic_NUMBER_OF_THREADS ()
  (when (eq JvmStatisticsData.jcell_NUMBER_OF_THREADS :jnone) (setq JvmStatisticsData.jcell_NUMBER_OF_THREADS nil) (setq JvmStatisticsData.jcell_NUMBER_OF_THREADS (JR.concat (JvmStatisticsData.jstatic_JVM_STATISTICS) "NUMBER_OF_THREADS")))
  JvmStatisticsData.jcell_NUMBER_OF_THREADS)
(defun JvmStatisticsData.jset_NUMBER_OF_THREADS (value) (setq JvmStatisticsData.jcell_NUMBER_OF_THREADS value))
(gv-define-simple-setter JvmStatisticsData.jstatic_NUMBER_OF_THREADS JvmStatisticsData.jset_NUMBER_OF_THREADS)

    
(defun JvmStatisticsData.jnew_0 ()
  (let ((this (make-instance 'JvmStatisticsData)))
    (JvmStatisticsData.jinit_0 this)
    this))

(defun JvmStatisticsData.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "" 0 this) nil)))
  this)


(JR.classPackage "JvmStatisticsData" "org.allbinary.logic.communication.java.vm.stats")

