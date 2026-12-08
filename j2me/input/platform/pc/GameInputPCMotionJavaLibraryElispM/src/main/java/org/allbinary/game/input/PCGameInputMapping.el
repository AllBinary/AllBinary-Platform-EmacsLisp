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
;;;; package org.allbinary.game.input

(defclass PCGameInputMapping (PersistentInputMapping)
  ())

    
(defun PCGameInputMapping.jnew_0 ()
  (let ((this (make-instance 'PCGameInputMapping)))
    (PCGameInputMapping.jinit_0 this)
    this))

(defun PCGameInputMapping.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "PersistentInputMapping" 1 this (slot-value (GamePersistanceStrings.jm_getInstance_0) 'f_SAVED_INPUT_CONFIGURATION_RECORD_ID)) nil)))
  this)

    
(unless (fboundp 'jm_init_1) (cl-defgeneric jm_init_1 (this p1)))
(cl-defmethod jm_init_1 ((this PCGameInputMapping) l_abeClientInformation)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INIT))
        (PCKeyFactory.jm_getInstance_0)
        (TouchMotionGestureFactory.jm_getInstance_0)
        (TrackballMotionGestureFactory.jm_getInstance_0)
        (BasicTouchInputFactory.jm_getInstance_0)
        (JR.superCall (quote PersistentInputMapping) (function jm_init_1) this l_abeClientInformation)
        (if (or (= (jm_getTotalMapped_0 this) 0) (jm_isDefaultNew_0 this))
            (progn
            (jm_addMapping_1 (jm_getInputMapping_0 this) (jm_getDefault_0 this))
            (jm_save_1 this l_abeClientInformation))))))

    
(unless (fboundp 'jm_isDelete_1) (cl-defgeneric jm_isDelete_1 (this p1)))
(cl-defmethod jm_isDelete_1 ((this PCGameInputMapping) l_input)
  (if (or (and l_input (with-no-warnings (cl-next-method-p)) (cl-find-class 'Input) (not (JR.instanceOf l_input 'Input)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (if (eq l_input (slot-value (PCKeyFactory.jm_getInstance_0) 'f_DEL))
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil)))))))

    
(unless (fboundp 'jm_isSystemInput_1) (cl-defgeneric jm_isSystemInput_1 (this p1)))
(cl-defmethod jm_isSystemInput_1 ((this PCGameInputMapping) l_input)
  (if (or (and l_input (with-no-warnings (cl-next-method-p)) (cl-find-class 'Input) (not (JR.instanceOf l_input 'Input)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil)))))
(JR.inheritStatics "PCGameInputMapping" "PersistentInputMapping")


(JR.classPackage "PCGameInputMapping" "org.allbinary.game.input")

