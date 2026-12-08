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

(defclass ChangeColorProcessor (ModifierBaseProcessor)
  ())

(defvar ChangeColorProcessor.jcell_instanceC :jnone)
(defun ChangeColorProcessor.jstatic_instanceC ()
  (when (eq ChangeColorProcessor.jcell_instanceC :jnone) (setq ChangeColorProcessor.jcell_instanceC nil) (setq ChangeColorProcessor.jcell_instanceC (ChangeColorProcessor.jnew_0)))
  ChangeColorProcessor.jcell_instanceC)
(defun ChangeColorProcessor.jset_instanceC (value) (setq ChangeColorProcessor.jcell_instanceC value))
(gv-define-simple-setter ChangeColorProcessor.jstatic_instanceC ChangeColorProcessor.jset_instanceC)

(defun ChangeColorProcessor.jnew_0 ()
  (let ((this (make-instance 'ChangeColorProcessor)))
    (ChangeColorProcessor.jinit_0 this)
    this))

(defun ChangeColorProcessor.jinit_0 (this)
  (JR.superInit "ModifierBaseProcessor" 0 this)
  this)

    
(defun ChangeColorProcessor.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ChangeColorProcessor.jstatic_instanceC)))))

    
(unless (fboundp 'jm_updateColor_5) (cl-defgeneric jm_updateColor_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_updateColor_5 ((this ChangeColorProcessor) l_imageModifierUtil l_originalImage l_imageToShow l_index l_basicColor)
  (if (or (and l_imageModifierUtil (with-no-warnings (cl-next-method-p)) (cl-find-class 'ImageModifierUtil) (not (JR.instanceOf l_imageModifierUtil 'ImageModifierUtil))) (and l_originalImage (with-no-warnings (cl-next-method-p)) (cl-find-class 'Image) (not (JR.instanceOf l_originalImage 'Image))) (and l_imageToShow (with-no-warnings (cl-next-method-p)) (cl-find-class 'Image) (not (JR.instanceOf l_imageToShow 'Image))) (and l_basicColor (with-no-warnings (cl-next-method-p)) (cl-find-class 'BasicColor) (not (JR.instanceOf l_basicColor 'BasicColor)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_changeColor_4 l_imageModifierUtil l_originalImage l_imageToShow l_index l_basicColor)))))
(JR.inheritStatics "ChangeColorProcessor" "ModifierBaseProcessor")


(JR.classPackage "ChangeColorProcessor" "org.allbinary.animation.image")

