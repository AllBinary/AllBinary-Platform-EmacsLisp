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
;;;; package org.allbinary.logic.visual.transform.template.customizer.widgets.title

(defclass TitleData (JObject)
  ((f_NAME :initform nil)
   (f_TEXT :initform nil)
   (f_VIEWNAMEKEY :initform nil)
   (f_MAXLEN :initform 0)))

(defvar TitleData.jcell_instance :jnone)
(defun TitleData.jstatic_instance ()
  (when (eq TitleData.jcell_instance :jnone) (setq TitleData.jcell_instance nil) (setq TitleData.jcell_instance (TitleData.jnew_0)))
  TitleData.jcell_instance)
(defun TitleData.jset_instance (value) (setq TitleData.jcell_instance value))
(gv-define-simple-setter TitleData.jstatic_instance TitleData.jset_instance)

    
(defun TitleData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TitleData.jstatic_instance)))))

    
(defun TitleData.jnew_0 ()
  (let ((this (make-instance 'TitleData)))
    (TitleData.jinit_0 this)
    this))

(defun TitleData.jinit_0 (this)
    (setf (slot-value this 'f_NAME) "TITLE_NAME")
    (setf (slot-value this 'f_TEXT) "TITLE_TEXT")
    (setf (slot-value this 'f_VIEWNAMEKEY) "Title")
    (setf (slot-value this 'f_MAXLEN) 255)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "TitleData" "org.allbinary.logic.visual.transform.template.customizer.widgets.title")

