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
;;;; package org.allbinary.graphics.displayable

(defclass GameTickDisplayInfoSingleton (JObject)
  ((f_displayInfoSingleton :initform nil)
   (f_lastWidth :initform 0)
   (f_lastHeight :initform 0)
   (f_lastHalfWidth :initform 0)
   (f_lastHalfHeight :initform 0)))

(defvar GameTickDisplayInfoSingleton.jcell_instance :jnone)
(defun GameTickDisplayInfoSingleton.jstatic_instance ()
  (when (eq GameTickDisplayInfoSingleton.jcell_instance :jnone) (setq GameTickDisplayInfoSingleton.jcell_instance nil) (setq GameTickDisplayInfoSingleton.jcell_instance (GameTickDisplayInfoSingleton.jnew_0)))
  GameTickDisplayInfoSingleton.jcell_instance)
(defun GameTickDisplayInfoSingleton.jset_instance (value) (setq GameTickDisplayInfoSingleton.jcell_instance value))
(gv-define-simple-setter GameTickDisplayInfoSingleton.jstatic_instance GameTickDisplayInfoSingleton.jset_instance)

(defun GameTickDisplayInfoSingleton.jnew_0 ()
  (let ((this (make-instance 'GameTickDisplayInfoSingleton)))
    (GameTickDisplayInfoSingleton.jinit_0 this)
    this))

(defun GameTickDisplayInfoSingleton.jinit_0 (this)
    (setf (slot-value this 'f_displayInfoSingleton) (DisplayInfoSingleton.jm_getInstance_0))
    (setf (slot-value this 'f_lastWidth) (jm_getLastWidth_0 (JR.lexicalField this 'f_displayInfoSingleton)))
    (setf (slot-value this 'f_lastHeight) (jm_getLastHeight_0 (JR.lexicalField this 'f_displayInfoSingleton)))
    (setf (slot-value this 'f_lastHalfWidth) (jm_getLastHalfWidth_0 (JR.lexicalField this 'f_displayInfoSingleton)))
    (setf (slot-value this 'f_lastHalfHeight) (jm_getLastHalfHeight_0 (JR.lexicalField this 'f_displayInfoSingleton)))
  this)

    
(defun GameTickDisplayInfoSingleton.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GameTickDisplayInfoSingleton.jstatic_instance)))))

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this GameTickDisplayInfoSingleton))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_lastWidth) (jm_getLastWidth_0 (JR.lexicalField this 'f_displayInfoSingleton)))
        (setf (JR.lexicalField this 'f_lastHeight) (jm_getLastHeight_0 (JR.lexicalField this 'f_displayInfoSingleton)))
        (setf (JR.lexicalField this 'f_lastHalfWidth) (jm_getLastHalfWidth_0 (JR.lexicalField this 'f_displayInfoSingleton)))
        (setf (JR.lexicalField this 'f_lastHalfHeight) (jm_getLastHalfHeight_0 (JR.lexicalField this 'f_displayInfoSingleton))))))

    
(unless (fboundp 'jm_getLastWidth_0) (cl-defgeneric jm_getLastWidth_0 (this)))
(cl-defmethod jm_getLastWidth_0 ((this GameTickDisplayInfoSingleton))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_lastWidth)))))

    
(unless (fboundp 'jm_getLastHeight_0) (cl-defgeneric jm_getLastHeight_0 (this)))
(cl-defmethod jm_getLastHeight_0 ((this GameTickDisplayInfoSingleton))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_lastHeight)))))

    
(unless (fboundp 'jm_getLastHalfWidth_0) (cl-defgeneric jm_getLastHalfWidth_0 (this)))
(cl-defmethod jm_getLastHalfWidth_0 ((this GameTickDisplayInfoSingleton))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_lastHalfWidth)))))

    
(unless (fboundp 'jm_getLastHalfHeight_0) (cl-defgeneric jm_getLastHalfHeight_0 (this)))
(cl-defmethod jm_getLastHalfHeight_0 ((this GameTickDisplayInfoSingleton))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_lastHalfHeight)))))


(JR.classPackage "GameTickDisplayInfoSingleton" "org.allbinary.graphics.displayable")

