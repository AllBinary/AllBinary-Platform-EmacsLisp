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
;;;; package org.allbinary.android.input.motion.event

(defclass AnalogControllerConfigurationEventHandler (BasicEventHandler)
  ((f_list :initform nil)))

(defvar AnalogControllerConfigurationEventHandler.jcell_instance :jnone)
(defun AnalogControllerConfigurationEventHandler.jstatic_instance ()
  (when (eq AnalogControllerConfigurationEventHandler.jcell_instance :jnone) (setq AnalogControllerConfigurationEventHandler.jcell_instance nil) (setq AnalogControllerConfigurationEventHandler.jcell_instance (AnalogControllerConfigurationEventHandler.jnew_0)))
  AnalogControllerConfigurationEventHandler.jcell_instance)
(defun AnalogControllerConfigurationEventHandler.jset_instance (value) (setq AnalogControllerConfigurationEventHandler.jcell_instance value))
(gv-define-simple-setter AnalogControllerConfigurationEventHandler.jstatic_instance AnalogControllerConfigurationEventHandler.jset_instance)

    
(defun AnalogControllerConfigurationEventHandler.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AnalogControllerConfigurationEventHandler.jstatic_instance)))))

    
(defun AnalogControllerConfigurationEventHandler.jnew_0 ()
  (let ((this (make-instance 'AnalogControllerConfigurationEventHandler)))
    (AnalogControllerConfigurationEventHandler.jinit_0 this)
    this))

(defun AnalogControllerConfigurationEventHandler.jinit_0 (this)
  (JR.superInit "BasicEventHandler" 0 this)
    (setf (slot-value this 'f_list) (BasicArrayListD.jnew_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_addListener_1) (cl-defgeneric jm_addListener_1 (this p1)))
(cl-defmethod jm_addListener_1 ((this AnalogControllerConfigurationEventHandler) l_analogControllerConfigurationEventListenerInterface)
  (let ()
    (cl-block jreturn
        (if (not (jm_contains_1 (JR.lexicalField this 'f_list) l_analogControllerConfigurationEventListenerInterface))
            (progn
            (jm_add_1 (JR.lexicalField this 'f_list) l_analogControllerConfigurationEventListenerInterface))))))

    
(unless (fboundp 'jm_removeAllListeners_0) (cl-defgeneric jm_removeAllListeners_0 (this)))
(cl-defmethod jm_removeAllListeners_0 ((this AnalogControllerConfigurationEventHandler))
  (let ()
    (cl-block jreturn
        (jm_clear_0 (JR.lexicalField this 'f_list))
        (JR.superCall (quote BasicEventHandler) (function jm_removeAllListeners_0) this))))

    
(unless (fboundp 'jm_removeListener_1) (cl-defgeneric jm_removeListener_1 (this p1)))
(cl-defmethod jm_removeListener_1 ((this AnalogControllerConfigurationEventHandler) l_eventListenerInterface)
  (let ()
    (cl-block jreturn
        (jm_remove_1 (JR.lexicalField this 'f_list) l_eventListenerInterface)
        (JR.superCall (quote BasicEventHandler) (function jm_removeListener_1) this l_eventListenerInterface))))

    
(unless (fboundp 'jm_fireEvent_1) (cl-defgeneric jm_fireEvent_1 (this p1)))
(cl-defmethod jm_fireEvent_1 ((this AnalogControllerConfigurationEventHandler) l_eventObject)
  (if (or (and l_eventObject (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryEventObject) (not (JR.instanceOf l_eventObject 'AllBinaryEventObject)))) (cl-call-next-method)
  (let (l_playerGameInput l_index)
    (cl-block jreturn
        (progn
            (setf l_index (jm_size_0 (JR.lexicalField this 'f_list)))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (condition-case jcaught (progn
                (setf l_playerGameInput (aref (slot-value (JR.lexicalField this 'f_list) 'f_objectArray) l_index))
                (jm_onAnalogControllerConfigurationEvent_1 l_playerGameInput l_eventObject)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (EventStrings.jm_getInstance_0) 'f_FIRE_EVENT) l_e))) (t (signal (car jcaught) (cdr jcaught))))))))))
        (JR.superCall (quote BasicEventHandler) (function jm_fireEvent_1) this l_eventObject)))))

    
(unless (fboundp 'jm_process_2) (cl-defgeneric jm_process_2 (this p1 p2)))
(cl-defmethod jm_process_2 ((this AnalogControllerConfigurationEventHandler) l_eventObject l_eventListenerInterface)
  (if (or (and l_eventObject (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryEventObject) (not (JR.instanceOf l_eventObject 'AllBinaryEventObject)))) (cl-call-next-method)
  (let (l_analogControllerConfigurationEventListenerInterface)
    (cl-block jreturn
        (setf l_analogControllerConfigurationEventListenerInterface l_eventListenerInterface)
        (jm_onAnalogControllerConfigurationEvent_1 l_analogControllerConfigurationEventListenerInterface l_eventObject)))))
(JR.inheritStatics "AnalogControllerConfigurationEventHandler" "BasicEventHandler")


(JR.classPackage "AnalogControllerConfigurationEventHandler" "org.allbinary.android.input.motion.event")

