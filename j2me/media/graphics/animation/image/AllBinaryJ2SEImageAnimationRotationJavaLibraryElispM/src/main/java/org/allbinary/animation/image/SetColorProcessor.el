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

(defclass SetColorProcessor (ModifierBaseProcessor)
  ())

(defvar SetColorProcessor.jcell_instanceC :jnone)
(defun SetColorProcessor.jstatic_instanceC ()
  (when (eq SetColorProcessor.jcell_instanceC :jnone) (setq SetColorProcessor.jcell_instanceC nil) (setq SetColorProcessor.jcell_instanceC (SetColorProcessor.jnew_0)))
  SetColorProcessor.jcell_instanceC)
(defun SetColorProcessor.jset_instanceC (value) (setq SetColorProcessor.jcell_instanceC value))
(gv-define-simple-setter SetColorProcessor.jstatic_instanceC SetColorProcessor.jset_instanceC)

(defun SetColorProcessor.jnew_0 ()
  (let ((this (make-instance 'SetColorProcessor)))
    (SetColorProcessor.jinit_0 this)
    this))

(defun SetColorProcessor.jinit_0 (this)
  (JR.superInit "ModifierBaseProcessor" 0 this)
  this)

    
(defun SetColorProcessor.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (SetColorProcessor.jstatic_instanceC)))))

    
(unless (fboundp 'jm_updateColor_5) (cl-defgeneric jm_updateColor_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_updateColor_5 ((this SetColorProcessor) l_imageModifierUtil l_originalImage l_imageToShow l_index l_basicColor)
  (if (or (and l_imageModifierUtil (with-no-warnings (cl-next-method-p)) (cl-find-class 'ImageModifierUtil) (not (JR.instanceOf l_imageModifierUtil 'ImageModifierUtil))) (and l_originalImage (with-no-warnings (cl-next-method-p)) (cl-find-class 'Image) (not (JR.instanceOf l_originalImage 'Image))) (and l_imageToShow (with-no-warnings (cl-next-method-p)) (cl-find-class 'Image) (not (JR.instanceOf l_imageToShow 'Image))) (and l_basicColor (with-no-warnings (cl-next-method-p)) (cl-find-class 'BasicColor) (not (JR.instanceOf l_basicColor 'BasicColor)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_setColor_4 l_imageModifierUtil l_originalImage l_imageToShow l_index l_basicColor)))))
(JR.inheritStatics "SetColorProcessor" "ModifierBaseProcessor")


(JR.classPackage "SetColorProcessor" "org.allbinary.animation.image")

