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
;;;; package org.allbinary.media.graphics.geography.map.event

(defclass GeographicMapCellPositionEventHandler (BasicEventHandler)
  ((f_list :initform nil)))

(defvar GeographicMapCellPositionEventHandler.jcell_instance :jnone)
(defun GeographicMapCellPositionEventHandler.jstatic_instance ()
  (when (eq GeographicMapCellPositionEventHandler.jcell_instance :jnone) (setq GeographicMapCellPositionEventHandler.jcell_instance nil) (setq GeographicMapCellPositionEventHandler.jcell_instance (GeographicMapCellPositionEventHandler.jnew_0)))
  GeographicMapCellPositionEventHandler.jcell_instance)
(defun GeographicMapCellPositionEventHandler.jset_instance (value) (setq GeographicMapCellPositionEventHandler.jcell_instance value))
(gv-define-simple-setter GeographicMapCellPositionEventHandler.jstatic_instance GeographicMapCellPositionEventHandler.jset_instance)

    
(defun GeographicMapCellPositionEventHandler.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GeographicMapCellPositionEventHandler.jstatic_instance)))))

    
(defun GeographicMapCellPositionEventHandler.jnew_0 ()
  (let ((this (make-instance 'GeographicMapCellPositionEventHandler)))
    (GeographicMapCellPositionEventHandler.jinit_0 this)
    this))

(defun GeographicMapCellPositionEventHandler.jinit_0 (this)
  (JR.superInit "BasicEventHandler" 0 this)
    (setf (slot-value this 'f_list) (BasicArrayListD.jnew_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_addListener_1) (cl-defgeneric jm_addListener_1 (this p1)))
(cl-defmethod jm_addListener_1 ((this GeographicMapCellPositionEventHandler) l_miniMapLayer)
  (let ()
    (cl-block jreturn
        (if (not (jm_contains_1 (JR.lexicalField this 'f_list) l_miniMapLayer))
            (progn
            (jm_add_1 (JR.lexicalField this 'f_list) l_miniMapLayer))))))

    
(unless (fboundp 'jm_removeAllListeners_0) (cl-defgeneric jm_removeAllListeners_0 (this)))
(cl-defmethod jm_removeAllListeners_0 ((this GeographicMapCellPositionEventHandler))
  (let ()
    (cl-block jreturn
        (jm_clear_0 (JR.lexicalField this 'f_list))
        (JR.superCall (quote BasicEventHandler) (function jm_removeAllListeners_0) this))))

    
(unless (fboundp 'jm_removeListener_1) (cl-defgeneric jm_removeListener_1 (this p1)))
(cl-defmethod jm_removeListener_1 ((this GeographicMapCellPositionEventHandler) l_eventListenerInterface)
  (let ()
    (cl-block jreturn
        (jm_remove_1 (JR.lexicalField this 'f_list) l_eventListenerInterface)
        (JR.superCall (quote BasicEventHandler) (function jm_removeListener_1) this l_eventListenerInterface))))

    
(unless (fboundp 'jm_fireEvent_1) (cl-defgeneric jm_fireEvent_1 (this p1)))
(cl-defmethod jm_fireEvent_1 ((this GeographicMapCellPositionEventHandler) l_eventObject)
  (if (or (and l_eventObject (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryEventObject) (not (JR.instanceOf l_eventObject 'AllBinaryEventObject)))) (cl-call-next-method)
  (let (l_miniMapLayer l_index)
    (cl-block jreturn
        (progn
            (setf l_index (jm_size_0 (JR.lexicalField this 'f_list)))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (condition-case jcaught (progn
                (setf l_miniMapLayer (jm_get_1 (JR.lexicalField this 'f_list) l_index))
                (jm_onGeographicMapCellPositionEvent_1 l_miniMapLayer l_eventObject)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (EventStrings.jm_getInstance_0) 'f_FIRE_EVENT) l_e))) (t (signal (car jcaught) (cdr jcaught))))))))))
        (JR.superCall (quote BasicEventHandler) (function jm_fireEvent_1) this l_eventObject)))))

    
(unless (fboundp 'jm_fireRemoveEvent_1) (cl-defgeneric jm_fireRemoveEvent_1 (this p1)))
(cl-defmethod jm_fireRemoveEvent_1 ((this GeographicMapCellPositionEventHandler) l_eventObject)
  (let (l_list l_miniMapLayer l_index l_eventListenerInterface l_geographicMapCellPositionEventListenerInterface l_size)
    (cl-block jreturn
        (setf l_list (JR.lexicalField this 'f_eventListenerInterfaceList))
        (progn
            (setf l_index (jm_size_0 (JR.lexicalField this 'f_list)))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (condition-case jcaught (progn
                (setf l_miniMapLayer (jm_get_1 (JR.lexicalField this 'f_list) l_index))
                (jm_onRemoveGeographicMapCellPositionEvent_1 l_miniMapLayer l_eventObject)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (EventStrings.jm_getInstance_0) 'f_FIRE_EVENT) l_e))) (t (signal (car jcaught) (cdr jcaught))))))))))
        (setf l_eventListenerInterface nil)
        (setf l_geographicMapCellPositionEventListenerInterface nil)
        (setf l_size (jm_size_0 l_list))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (condition-case jcaught (progn
                (setf l_eventListenerInterface (jm_get_1 l_list l_index))
                (setf l_geographicMapCellPositionEventListenerInterface l_eventListenerInterface)
                (jm_onRemoveGeographicMapCellPositionEvent_1 l_geographicMapCellPositionEventListenerInterface l_eventObject)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (EventStrings.jm_getInstance_0) 'f_FIRE_EVENT) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_process_2) (cl-defgeneric jm_process_2 (this p1 p2)))
(cl-defmethod jm_process_2 ((this GeographicMapCellPositionEventHandler) l_eventObject l_eventListenerInterface)
  (if (or (and l_eventObject (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryEventObject) (not (JR.instanceOf l_eventObject 'AllBinaryEventObject)))) (cl-call-next-method)
  (let (l_geographicMapCellPositionEventListenerInterface)
    (cl-block jreturn
        (setf l_geographicMapCellPositionEventListenerInterface l_eventListenerInterface)
        (jm_onGeographicMapCellPositionEvent_1 l_geographicMapCellPositionEventListenerInterface l_eventObject)))))
(JR.inheritStatics "GeographicMapCellPositionEventHandler" "BasicEventHandler")


(JR.classPackage "GeographicMapCellPositionEventHandler" "org.allbinary.media.graphics.geography.map.event")

