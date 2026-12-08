;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2026 AllBinary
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
;;;; package org.allbinary

;like microemu-playn, so the languages without overloading can be generated. J2ME uses the MIDP overloads.
(defclass MIDPUtil (JObject)
  ())

(defvar MIDPUtil.jcell_instance :jnone)
(defun MIDPUtil.jstatic_instance ()
  (when (eq MIDPUtil.jcell_instance :jnone) (setq MIDPUtil.jcell_instance nil) (setq MIDPUtil.jcell_instance (MIDPUtil.jnew_0)))
  MIDPUtil.jcell_instance)
(defun MIDPUtil.jset_instance (value) (setq MIDPUtil.jcell_instance value))
(gv-define-simple-setter MIDPUtil.jstatic_instance MIDPUtil.jset_instance)

(defun MIDPUtil.jnew_0 ()
  (let ((this (make-instance 'MIDPUtil)))
    (MIDPUtil.jinit_0 this)
    this))

(defun MIDPUtil.jinit_0 (this)
  this)

    
(defun MIDPUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (MIDPUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_createImageWH_2) (cl-defgeneric jm_createImageWH_2 (this p1 p2)))
(cl-defmethod jm_createImageWH_2 ((this MIDPUtil) l_width l_height)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (Image.jm_createImageWH_2 l_width l_height)))))

    
(unless (fboundp 'jm_createImageFromByteArray_3) (cl-defgeneric jm_createImageFromByteArray_3 (this p1 p2 p3)))
(cl-defmethod jm_createImageFromByteArray_3 ((this MIDPUtil) l_imageData l_imageOffset l_imageLength)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (Image.jm_createImageFromByteArray_3 l_imageData l_imageOffset l_imageLength)))))

    
(unless (fboundp 'jm_createImageFromInputStream_1) (cl-defgeneric jm_createImageFromInputStream_1 (this p1)))
(cl-defmethod jm_createImageFromInputStream_1 ((this MIDPUtil) l_inputStream)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (Image.jm_createImageFromInputStream_1 l_inputStream)))))

    
(unless (fboundp 'jm_createPlayerFromInputStream_2) (cl-defgeneric jm_createPlayerFromInputStream_2 (this p1 p2)))
(cl-defmethod jm_createPlayerFromInputStream_2 ((this MIDPUtil) l_inputStream l_type)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (Manager.jm_createPlayerFromInputStream_2 l_inputStream l_type)))))

    
(unless (fboundp 'jm_appendItem_2) (cl-defgeneric jm_appendItem_2 (this p1 p2)))
(cl-defmethod jm_appendItem_2 ((this MIDPUtil) l_form l_item)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_append_1 l_form l_item)))))


(JR.classPackage "MIDPUtil" "org.allbinary")

