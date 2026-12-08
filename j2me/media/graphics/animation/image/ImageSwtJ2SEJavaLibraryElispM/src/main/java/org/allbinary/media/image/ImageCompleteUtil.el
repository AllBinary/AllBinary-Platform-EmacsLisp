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
;;;; package org.allbinary.media.image

(defclass ImageCompleteUtil (JObject)
  ())

(defvar ImageCompleteUtil.jcell_instance :jnone)
(defun ImageCompleteUtil.jstatic_instance ()
  (when (eq ImageCompleteUtil.jcell_instance :jnone) (setq ImageCompleteUtil.jcell_instance nil) (setq ImageCompleteUtil.jcell_instance (ImageCompleteUtil.jnew_0)))
  ImageCompleteUtil.jcell_instance)
(defun ImageCompleteUtil.jset_instance (value) (setq ImageCompleteUtil.jcell_instance value))
(gv-define-simple-setter ImageCompleteUtil.jstatic_instance ImageCompleteUtil.jset_instance)

(defun ImageCompleteUtil.jnew_0 ()
  (let ((this (make-instance 'ImageCompleteUtil)))
    (ImageCompleteUtil.jinit_0 this)
    this))

(defun ImageCompleteUtil.jinit_0 (this)
  this)

    
(defun ImageCompleteUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ImageCompleteUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_waitForImage_2) (cl-defgeneric jm_waitForImage_2 (this p1 p2)))
(cl-defmethod jm_waitForImage_2 ((this ImageCompleteUtil) l_image l_name)
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "ImageCompleteUtil" "org.allbinary.media.image")

