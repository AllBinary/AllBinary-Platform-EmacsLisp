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
;;;; package org.allbinary.game

(defclass Intermission (JObject)
  ((f_enabled :initform nil)
   (f_timeElapsedHelper :initform nil)
   (f_intermissionEnableListener :initform nil)))

(JR.registerInterfaces (quote Intermission) (quote (IntermissionInterface )))

    
(defun Intermission.jnew_0 ()
  (let ((this (make-instance 'Intermission)))
    (Intermission.jinit_0 this)
    this))

(defun Intermission.jinit_0 (this)
    
    (setf (slot-value this 'f_timeElapsedHelper) (TimeDelayHelper.jnew_1 0))
    (setf (slot-value this 'f_intermissionEnableListener) (NullIntermissionEnableListener.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_setListener_1) (cl-defgeneric jm_setListener_1 (this p1)))
(cl-defmethod jm_setListener_1 ((this Intermission) l_enableListener)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_intermissionEnableListener) l_enableListener))))

    
(unless (fboundp 'jm_getTimeDelayHelper_0) (cl-defgeneric jm_getTimeDelayHelper_0 (this)))
(cl-defmethod jm_getTimeDelayHelper_0 ((this Intermission))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_timeElapsedHelper)))))

    
(unless (fboundp 'jm_setEnabled_1) (cl-defgeneric jm_setEnabled_1 (this p1)))
(cl-defmethod jm_setEnabled_1 ((this Intermission) l_enabled)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_enabled) l_enabled)
        (if (jm_isEnabled_0 this)
            (progn
            (jm_setStartTimeTNT_0 (jm_getTimeDelayHelper_0 this))))
        (jm_notifyIntermission_1 (JR.lexicalField this 'f_intermissionEnableListener) l_enabled))))

    
(unless (fboundp 'jm_isEnabled_0) (cl-defgeneric jm_isEnabled_0 (this)))
(cl-defmethod jm_isEnabled_0 ((this Intermission))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_enabled)))))
(JR.inheritStatics "Intermission" "IntermissionInterface")


(JR.classPackage "Intermission" "org.allbinary.game")

