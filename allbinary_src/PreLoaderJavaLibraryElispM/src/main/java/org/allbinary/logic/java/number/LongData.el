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
;;;; package org.allbinary.logic.java.number

(defclass LongData (JObject)
  ())

(defvar LongData.jcell_MAX_LONG_LENGTH :jnone)
(defun LongData.jstatic_MAX_LONG_LENGTH ()
  (when (eq LongData.jcell_MAX_LONG_LENGTH :jnone) (setq LongData.jcell_MAX_LONG_LENGTH 0) (setq LongData.jcell_MAX_LONG_LENGTH (length (jm_toString_0 (Long.jstatic_MAX_VALUE)))))
  LongData.jcell_MAX_LONG_LENGTH)
(defun LongData.jset_MAX_LONG_LENGTH (value) (setq LongData.jcell_MAX_LONG_LENGTH value))
(gv-define-simple-setter LongData.jstatic_MAX_LONG_LENGTH LongData.jset_MAX_LONG_LENGTH)

    
(defun LongData.jnew_0 ()
  (let ((this (make-instance 'LongData)))
    (LongData.jinit_0 this)
    this))

(defun LongData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "LongData" "org.allbinary.logic.java.number")

