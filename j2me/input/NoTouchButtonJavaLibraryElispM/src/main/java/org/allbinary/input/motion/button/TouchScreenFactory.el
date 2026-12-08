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
;;;; package org.allbinary.input.motion.button

(defclass TouchScreenFactory (JObject)
  ((f_multiTouch :initform nil)
   (f_touch :initform nil)
   (f_touchScreenType :initform nil)))

(defvar TouchScreenFactory.jcell_SINGLETON :jnone)
(defun TouchScreenFactory.jstatic_SINGLETON ()
  (when (eq TouchScreenFactory.jcell_SINGLETON :jnone) (setq TouchScreenFactory.jcell_SINGLETON nil) (setq TouchScreenFactory.jcell_SINGLETON (TouchScreenFactory.jnew_0)))
  TouchScreenFactory.jcell_SINGLETON)
(defun TouchScreenFactory.jset_SINGLETON (value) (setq TouchScreenFactory.jcell_SINGLETON value))
(gv-define-simple-setter TouchScreenFactory.jstatic_SINGLETON TouchScreenFactory.jset_SINGLETON)

    
(defun TouchScreenFactory.jnew_0 ()
  (let ((this (make-instance 'TouchScreenFactory)))
    (TouchScreenFactory.jinit_0 this)
    this))

(defun TouchScreenFactory.jinit_0 (this)
    
    
    (setf (slot-value this 'f_touchScreenType) (slot-value (TouchScreenTypesFactory.jm_getInstance_0) 'f_NOTOUCH))
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun TouchScreenFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TouchScreenFactory.jstatic_SINGLETON)))))

    
(unless (fboundp 'jm_isMultiTouch_0) (cl-defgeneric jm_isMultiTouch_0 (this)))
(cl-defmethod jm_isMultiTouch_0 ((this TouchScreenFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_multiTouch)))))

    
(unless (fboundp 'jm_setTouch_1) (cl-defgeneric jm_setTouch_1 (this p1)))
(cl-defmethod jm_setTouch_1 ((this TouchScreenFactory) l_touch)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_isTouch_0) (cl-defgeneric jm_isTouch_0 (this)))
(cl-defmethod jm_isTouch_0 ((this TouchScreenFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_touch)))))

    
(unless (fboundp 'jm_getTouchScreenType_0) (cl-defgeneric jm_getTouchScreenType_0 (this)))
(cl-defmethod jm_getTouchScreenType_0 ((this TouchScreenFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_touchScreenType)))))


(JR.classPackage "TouchScreenFactory" "org.allbinary.input.motion.button")

