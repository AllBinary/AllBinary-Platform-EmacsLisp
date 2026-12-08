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

(defclass AlphaProcessor (ModifierBaseProcessor)
  ())

(defvar AlphaProcessor.jcell_instanceC :jnone)
(defun AlphaProcessor.jstatic_instanceC ()
  (when (eq AlphaProcessor.jcell_instanceC :jnone) (setq AlphaProcessor.jcell_instanceC nil) (setq AlphaProcessor.jcell_instanceC (AlphaProcessor.jnew_0)))
  AlphaProcessor.jcell_instanceC)
(defun AlphaProcessor.jset_instanceC (value) (setq AlphaProcessor.jcell_instanceC value))
(gv-define-simple-setter AlphaProcessor.jstatic_instanceC AlphaProcessor.jset_instanceC)

(defun AlphaProcessor.jnew_0 ()
  (let ((this (make-instance 'AlphaProcessor)))
    (AlphaProcessor.jinit_0 this)
    this))

(defun AlphaProcessor.jinit_0 (this)
  (JR.superInit "ModifierBaseProcessor" 0 this)
  this)

    
(defun AlphaProcessor.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AlphaProcessor.jstatic_instanceC)))))

    
(unless (fboundp 'jm_updateAlpha_5) (cl-defgeneric jm_updateAlpha_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_updateAlpha_5 ((this AlphaProcessor) l_imageModifierUtil l_originalImage l_imageToShow l_index l_alpha)
  (if (or (and l_imageModifierUtil (with-no-warnings (cl-next-method-p)) (cl-find-class 'ImageModifierUtil) (not (JR.instanceOf l_imageModifierUtil 'ImageModifierUtil))) (and l_originalImage (with-no-warnings (cl-next-method-p)) (cl-find-class 'Image) (not (JR.instanceOf l_originalImage 'Image))) (and l_imageToShow (with-no-warnings (cl-next-method-p)) (cl-find-class 'Image) (not (JR.instanceOf l_imageToShow 'Image)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_setAlpha_4 l_imageModifierUtil l_originalImage l_imageToShow l_index l_alpha)))))
(JR.inheritStatics "AlphaProcessor" "ModifierBaseProcessor")


(JR.classPackage "AlphaProcessor" "org.allbinary.animation.image")

