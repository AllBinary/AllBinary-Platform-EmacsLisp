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
;;;; package org.allbinary.business.advertisement

(defclass BottomLimiter (JObject)
  ((f_bottom :initform 0)
   (f_deltaY :initform 0)
   (f_lower :initform 0)
   (f_higher :initform 0)))

(defvar BottomLimiter.jcell_instance :jnone)
(defun BottomLimiter.jstatic_instance ()
  (when (eq BottomLimiter.jcell_instance :jnone) (setq BottomLimiter.jcell_instance nil) (setq BottomLimiter.jcell_instance (BottomLimiter.jnew_0)))
  BottomLimiter.jcell_instance)
(defun BottomLimiter.jset_instance (value) (setq BottomLimiter.jcell_instance value))
(gv-define-simple-setter BottomLimiter.jstatic_instance BottomLimiter.jset_instance)

    
(defun BottomLimiter.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (BottomLimiter.jstatic_instance)))))

    
(defun BottomLimiter.jnew_0 ()
  (let ((this (make-instance 'BottomLimiter)))
    (BottomLimiter.jinit_0 this)
    this))

(defun BottomLimiter.jinit_0 (this)
    
    
    
    
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_init_2) (cl-defgeneric jm_init_2 (this p1 p2)))
(cl-defmethod jm_init_2 ((this BottomLimiter) l_lower l_higher)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_lower) l_lower)
        (setf (JR.lexicalField this 'f_higher) l_higher))))

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this BottomLimiter))
  (let (l_displayInfo l_gameAdState)
    (cl-block jreturn
        (setf l_displayInfo (DisplayInfoSingleton.jm_getInstance_0))
        (setf l_gameAdState (jm_getCurrentInstance_0 (GameAdStateFactory.jm_getInstance_0)))
        (if (jm_isShowingAt_0 l_gameAdState)
            (progn
            (setf (JR.lexicalField this 'f_deltaY) (JR.lexicalField this 'f_higher)))
            (progn
            (setf (JR.lexicalField this 'f_deltaY) (JR.lexicalField this 'f_lower))))
        (setf (JR.lexicalField this 'f_bottom) (JR.i32 (- (jm_getLastHeight_0 l_displayInfo) (JR.lexicalField this 'f_deltaY)))))))

    
(unless (fboundp 'jm_getDeltaY_0) (cl-defgeneric jm_getDeltaY_0 (this)))
(cl-defmethod jm_getDeltaY_0 ((this BottomLimiter))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_deltaY)))))

    
(unless (fboundp 'jm_getBottom_0) (cl-defgeneric jm_getBottom_0 (this)))
(cl-defmethod jm_getBottom_0 ((this BottomLimiter))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_bottom)))))


(JR.classPackage "BottomLimiter" "org.allbinary.business.advertisement")

