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

(defclass AlphaBaseProcessor (JObject)
  ())

(defvar AlphaBaseProcessor.jcell_instance :jnone)
(defun AlphaBaseProcessor.jstatic_instance ()
  (when (eq AlphaBaseProcessor.jcell_instance :jnone) (setq AlphaBaseProcessor.jcell_instance nil) (setq AlphaBaseProcessor.jcell_instance (AlphaBaseProcessor.jnew_0)))
  AlphaBaseProcessor.jcell_instance)
(defun AlphaBaseProcessor.jset_instance (value) (setq AlphaBaseProcessor.jcell_instance value))
(gv-define-simple-setter AlphaBaseProcessor.jstatic_instance AlphaBaseProcessor.jset_instance)

(defun AlphaBaseProcessor.jnew_0 ()
  (let ((this (make-instance 'AlphaBaseProcessor)))
    (AlphaBaseProcessor.jinit_0 this)
    this))

(defun AlphaBaseProcessor.jinit_0 (this)
  this)

    
(defun AlphaBaseProcessor.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AlphaBaseProcessor.jstatic_instance)))))

    
(unless (fboundp 'jm_setAlpha_4) (cl-defgeneric jm_setAlpha_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_setAlpha_4 ((this AlphaBaseProcessor) l_imageModifierUtil l_originalImage l_imageToShow l_alpha)
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "AlphaBaseProcessor" "org.allbinary.animation.image")

