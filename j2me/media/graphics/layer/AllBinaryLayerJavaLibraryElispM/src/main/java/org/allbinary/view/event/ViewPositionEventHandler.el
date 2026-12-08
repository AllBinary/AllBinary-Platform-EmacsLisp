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
;;;; package org.allbinary.view.event

(defclass ViewPositionEventHandler (BasicEventHandler)
  ((f_list :initform nil)))

(defvar ViewPositionEventHandler.jcell_SINGLETON :jnone)
(defun ViewPositionEventHandler.jstatic_SINGLETON ()
  (when (eq ViewPositionEventHandler.jcell_SINGLETON :jnone) (setq ViewPositionEventHandler.jcell_SINGLETON nil) (setq ViewPositionEventHandler.jcell_SINGLETON (ViewPositionEventHandler.jnew_0)))
  ViewPositionEventHandler.jcell_SINGLETON)
(defun ViewPositionEventHandler.jset_SINGLETON (value) (setq ViewPositionEventHandler.jcell_SINGLETON value))
(gv-define-simple-setter ViewPositionEventHandler.jstatic_SINGLETON ViewPositionEventHandler.jset_SINGLETON)

    
(defun ViewPositionEventHandler.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ViewPositionEventHandler.jstatic_SINGLETON)))))

    
(defun ViewPositionEventHandler.jnew_0 ()
  (let ((this (make-instance 'ViewPositionEventHandler)))
    (ViewPositionEventHandler.jinit_0 this)
    this))

(defun ViewPositionEventHandler.jinit_0 (this)
  (JR.superInit "BasicEventHandler" 0 this)
    (setf (slot-value this 'f_list) (BasicArrayListD.jnew_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_addListener_1) (cl-defgeneric jm_addListener_1 (this p1)))
(cl-defmethod jm_addListener_1 ((this ViewPositionEventHandler) l_layerInterface)
  (let ()
    (cl-block jreturn
        (if (not (jm_contains_1 (JR.lexicalField this 'f_list) l_layerInterface))
            (progn
            (jm_add_1 (JR.lexicalField this 'f_list) l_layerInterface))))))

    
(unless (fboundp 'jm_removeAllListeners_0) (cl-defgeneric jm_removeAllListeners_0 (this)))
(cl-defmethod jm_removeAllListeners_0 ((this ViewPositionEventHandler))
  (let ()
    (cl-block jreturn
        (jm_clear_0 (JR.lexicalField this 'f_list))
        (JR.superCall (quote BasicEventHandler) (function jm_removeAllListeners_0) this))))

    
(unless (fboundp 'jm_removeListener_1) (cl-defgeneric jm_removeListener_1 (this p1)))
(cl-defmethod jm_removeListener_1 ((this ViewPositionEventHandler) l_eventListenerInterface)
  (let ()
    (cl-block jreturn
        (jm_remove_1 (JR.lexicalField this 'f_list) l_eventListenerInterface)
        (JR.superCall (quote BasicEventHandler) (function jm_removeListener_1) this l_eventListenerInterface))))

    
(unless (fboundp 'jm_fireEvent_1) (cl-defgeneric jm_fireEvent_1 (this p1)))
(cl-defmethod jm_fireEvent_1 ((this ViewPositionEventHandler) l_eventObject)
  (if (or (and l_eventObject (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryEventObject) (not (JR.instanceOf l_eventObject 'AllBinaryEventObject)))) (cl-call-next-method)
  (let (l_layerInterface l_index)
    (cl-block jreturn
        (progn
            (setf l_index (jm_size_0 (JR.lexicalField this 'f_list)))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (condition-case jcaught (progn
                (setf l_layerInterface (aref (slot-value (JR.lexicalField this 'f_list) 'f_objectArray) l_index))
                (jm_onChangeEvent_1 l_layerInterface l_eventObject)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (EventStrings.jm_getInstance_0) 'f_FIRE_EVENT) l_e))) (t (signal (car jcaught) (cdr jcaught))))))))))
        (JR.superCall (quote BasicEventHandler) (function jm_fireEvent_1) this l_eventObject)))))

    
(unless (fboundp 'jm_process_2) (cl-defgeneric jm_process_2 (this p1 p2)))
(cl-defmethod jm_process_2 ((this ViewPositionEventHandler) l_eventObject l_eventListenerInterface)
  (if (or (and l_eventObject (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryEventObject) (not (JR.instanceOf l_eventObject 'AllBinaryEventObject)))) (cl-call-next-method)
  (let (l_viewPositionEventListenerInterface)
    (cl-block jreturn
        (setf l_viewPositionEventListenerInterface l_eventListenerInterface)
        (jm_onChangeEvent_1 l_viewPositionEventListenerInterface l_eventObject)))))
(JR.inheritStatics "ViewPositionEventHandler" "BasicEventHandler")


(JR.classPackage "ViewPositionEventHandler" "org.allbinary.view.event")

