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

(defclass ModifierBaseProcessor (JObject)
  ())

(defvar ModifierBaseProcessor.jcell_instance :jnone)
(defun ModifierBaseProcessor.jstatic_instance ()
  (when (eq ModifierBaseProcessor.jcell_instance :jnone) (setq ModifierBaseProcessor.jcell_instance nil) (setq ModifierBaseProcessor.jcell_instance (ModifierBaseProcessor.jnew_0)))
  ModifierBaseProcessor.jcell_instance)
(defun ModifierBaseProcessor.jset_instance (value) (setq ModifierBaseProcessor.jcell_instance value))
(gv-define-simple-setter ModifierBaseProcessor.jstatic_instance ModifierBaseProcessor.jset_instance)

(defun ModifierBaseProcessor.jnew_0 ()
  (let ((this (make-instance 'ModifierBaseProcessor)))
    (ModifierBaseProcessor.jinit_0 this)
    this))

(defun ModifierBaseProcessor.jinit_0 (this)
  this)

    
(defun ModifierBaseProcessor.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ModifierBaseProcessor.jstatic_instance)))))

    
(unless (fboundp 'jm_updateColor_5) (cl-defgeneric jm_updateColor_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_updateColor_5 ((this ModifierBaseProcessor) l_imageModifierUtil l_originalImage l_imageToShow l_index l_basicColor)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_updateAlpha_5) (cl-defgeneric jm_updateAlpha_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_updateAlpha_5 ((this ModifierBaseProcessor) l_imageModifierUtil l_originalImage l_imageToShow l_index l_alpha)
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "ModifierBaseProcessor" "org.allbinary.animation.image")

