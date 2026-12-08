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
;;;; package org.allbinary.logic.communication.log

(defclass LogData (JObject)
  ((f_MAX :initform 0)
   (f_extension :initform nil)
   (f_backupFileExt :initform nil)
   (f_ALLBINARY :initform nil)
   (f_NAME :initform nil)
   (f_DESCRIPTION :initform nil)))

(defun LogData.jnew_0 ()
  (let ((this (make-instance 'LogData)))
    (LogData.jinit_0 this)
    this))

(defun LogData.jinit_0 (this)
    (setf (slot-value this 'f_MAX) 5000000)
    (setf (slot-value this 'f_extension) "log")
    (setf (slot-value this 'f_backupFileExt) (JR.concat (JR.concat (JR.concat (slot-value (AbPathData.jm_getInstance_0) 'f_EXTENSION_SEP) "bak") (slot-value (AbPathData.jm_getInstance_0) 'f_EXTENSION_SEP)) "txt"))
    (setf (slot-value this 'f_ALLBINARY) "allbinary")
    (setf (slot-value this 'f_NAME) "LOG_NAME")
    (setf (slot-value this 'f_DESCRIPTION) "LOG_DESCRIPTION")
  this)


(JR.classPackage "LogData" "org.allbinary.logic.communication.log")

