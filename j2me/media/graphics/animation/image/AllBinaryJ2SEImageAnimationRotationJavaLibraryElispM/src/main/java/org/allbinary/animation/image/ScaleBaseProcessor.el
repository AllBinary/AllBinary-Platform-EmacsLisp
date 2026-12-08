;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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
;;;; package org.allbinary.animation.image

(defclass ScaleBaseProcessor (JObject)
  ())

(defvar ScaleBaseProcessor.jcell_instance :jnone)
(defun ScaleBaseProcessor.jstatic_instance ()
  (when (eq ScaleBaseProcessor.jcell_instance :jnone) (setq ScaleBaseProcessor.jcell_instance nil) (setq ScaleBaseProcessor.jcell_instance (ScaleBaseProcessor.jnew_0)))
  ScaleBaseProcessor.jcell_instance)
(defun ScaleBaseProcessor.jset_instance (value) (setq ScaleBaseProcessor.jcell_instance value))
(gv-define-simple-setter ScaleBaseProcessor.jstatic_instance ScaleBaseProcessor.jset_instance)

(defun ScaleBaseProcessor.jnew_0 ()
  (let ((this (make-instance 'ScaleBaseProcessor)))
    (ScaleBaseProcessor.jinit_0 this)
    this))

(defun ScaleBaseProcessor.jinit_0 (this)
  this)

    
(defun ScaleBaseProcessor.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ScaleBaseProcessor.jstatic_instance)))))

    
(unless (fboundp 'jm_update_8) (cl-defgeneric jm_update_8 (this p1 p2 p3 p4 p5 p6 p7 p8)))
(cl-defmethod jm_update_8 ((this ScaleBaseProcessor) l_originalImage l_originalImageArray l_imageToShowArray l_index l_scaleX l_scaleY l_maxScaleX l_maxScaleY)
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "ScaleBaseProcessor" "org.allbinary.animation.image")

