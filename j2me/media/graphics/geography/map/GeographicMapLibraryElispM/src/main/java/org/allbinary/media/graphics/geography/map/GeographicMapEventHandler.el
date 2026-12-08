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
;;;; package org.allbinary.media.graphics.geography.map

(defclass GeographicMapEventHandler (BasicEventHandler)
  ((f_list :initform nil)))

(defvar GeographicMapEventHandler.jcell_instance :jnone)
(defun GeographicMapEventHandler.jstatic_instance ()
  (when (eq GeographicMapEventHandler.jcell_instance :jnone) (setq GeographicMapEventHandler.jcell_instance nil) (setq GeographicMapEventHandler.jcell_instance (GeographicMapEventHandler.jnew_0)))
  GeographicMapEventHandler.jcell_instance)
(defun GeographicMapEventHandler.jset_instance (value) (setq GeographicMapEventHandler.jcell_instance value))
(gv-define-simple-setter GeographicMapEventHandler.jstatic_instance GeographicMapEventHandler.jset_instance)

    
(defun GeographicMapEventHandler.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GeographicMapEventHandler.jstatic_instance)))))

    
(defun GeographicMapEventHandler.jnew_0 ()
  (let ((this (make-instance 'GeographicMapEventHandler)))
    (GeographicMapEventHandler.jinit_0 this)
    this))

(defun GeographicMapEventHandler.jinit_0 (this)
  (JR.superInit "BasicEventHandler" 0 this)
    (setf (slot-value this 'f_list) (BasicArrayListD.jnew_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_addListener_1) (cl-defgeneric jm_addListener_1 (this p1)))
(cl-defmethod jm_addListener_1 ((this GeographicMapEventHandler) l_gameLayer)
  (let ()
    (cl-block jreturn
        (if (not (jm_contains_1 (JR.lexicalField this 'f_list) l_gameLayer))
            (progn
            (jm_add_1 (JR.lexicalField this 'f_list) l_gameLayer))))))

    
(unless (fboundp 'jm_removeAllListeners_0) (cl-defgeneric jm_removeAllListeners_0 (this)))
(cl-defmethod jm_removeAllListeners_0 ((this GeographicMapEventHandler))
  (let ()
    (cl-block jreturn
        (jm_clear_0 (JR.lexicalField this 'f_list))
        (JR.superCall (quote BasicEventHandler) (function jm_removeAllListeners_0) this))))

    
(unless (fboundp 'jm_removeListener_1) (cl-defgeneric jm_removeListener_1 (this p1)))
(cl-defmethod jm_removeListener_1 ((this GeographicMapEventHandler) l_eventListenerInterface)
  (let ()
    (cl-block jreturn
        (jm_remove_1 (JR.lexicalField this 'f_list) l_eventListenerInterface)
        (JR.superCall (quote BasicEventHandler) (function jm_removeListener_1) this l_eventListenerInterface))))

    
(unless (fboundp 'jm_fireEvent_0) (cl-defgeneric jm_fireEvent_0 (this)))
(cl-defmethod jm_fireEvent_0 ((this GeographicMapEventHandler))
  (let (l_gameLayer l_index)
    (cl-block jreturn
        (progn
            (setf l_index (jm_size_0 (JR.lexicalField this 'f_list)))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (condition-case jcaught (progn
                (setf l_gameLayer (jm_get_1 (JR.lexicalField this 'f_list) l_index))
                (jm_move_0 l_gameLayer)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (EventStrings.jm_getInstance_0) 'f_FIRE_EVENT) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))))))
(JR.inheritStatics "GeographicMapEventHandler" "BasicEventHandler")


(JR.classPackage "GeographicMapEventHandler" "org.allbinary.media.graphics.geography.map")

