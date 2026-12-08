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
;;;; package org.allbinary.game.tick

(defclass NullTickable (JObject)
  ((f_NAME :initform nil)))

(JR.registerInterfaces (quote NullTickable) (quote (TickableInterface )))

(defvar NullTickable.jcell_SINGLETON :jnone)
(defun NullTickable.jstatic_SINGLETON ()
  (when (eq NullTickable.jcell_SINGLETON :jnone) (setq NullTickable.jcell_SINGLETON nil) (setq NullTickable.jcell_SINGLETON (NullTickable.jnew_0)))
  NullTickable.jcell_SINGLETON)
(defun NullTickable.jset_SINGLETON (value) (setq NullTickable.jcell_SINGLETON value))
(gv-define-simple-setter NullTickable.jstatic_SINGLETON NullTickable.jset_SINGLETON)

(defun NullTickable.jnew_0 ()
  (let ((this (make-instance 'NullTickable)))
    (NullTickable.jinit_0 this)
    this))

(defun NullTickable.jinit_0 (this)
    (setf (slot-value this 'f_NAME) "NulLTickable")
  this)

    
(defun NullTickable.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NullTickable.jstatic_SINGLETON)))))

    
(unless (fboundp 'jm_processTick_1) (cl-defgeneric jm_processTick_1 (this p1)))
(cl-defmethod jm_processTick_1 ((this NullTickable) l_allBinaryLayerManager)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this NullTickable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_NAME)))))
(JR.inheritStatics "NullTickable" "TickableInterface")


(JR.classPackage "NullTickable" "org.allbinary.game.tick")

