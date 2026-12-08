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
;;;; package org.allbinary.logic.communication.smtp.event.handler

(defclass EmailEventHandlerUtil (JObject)
  ((f_logUtil :initform nil)))

(defvar EmailEventHandlerUtil.jcell_instance :jnone)
(defun EmailEventHandlerUtil.jstatic_instance ()
  (when (eq EmailEventHandlerUtil.jcell_instance :jnone) (setq EmailEventHandlerUtil.jcell_instance nil) (setq EmailEventHandlerUtil.jcell_instance (EmailEventHandlerUtil.jnew_0)))
  EmailEventHandlerUtil.jcell_instance)
(defun EmailEventHandlerUtil.jset_instance (value) (setq EmailEventHandlerUtil.jcell_instance value))
(gv-define-simple-setter EmailEventHandlerUtil.jstatic_instance EmailEventHandlerUtil.jset_instance)

    
(defun EmailEventHandlerUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (EmailEventHandlerUtil.jstatic_instance)))))

    
(defun EmailEventHandlerUtil.jnew_0 ()
  (let ((this (make-instance 'EmailEventHandlerUtil)))
    (EmailEventHandlerUtil.jinit_0 this)
    this))

(defun EmailEventHandlerUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getEventHandler_3) (cl-defgeneric jm_getEventHandler_3 (this p1 p2 p3)))
(cl-defmethod jm_getEventHandler_3 ((this EmailEventHandlerUtil) l_abeClientInformation l_userEmailEventNameData l_userVector)
  (let (l_stringBuffer l_userEmailEventHandler l_size l_userInterface l_vector l_index)
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_EMAILLOGGING))
            (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer "Returning UserEmailEventHandler for ")
            (jm_appendint_1 l_stringBuffer (jm_size_0 l_userVector))
            (jm_append_1 l_stringBuffer " users.")
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "getEventHandler")))
        (setf l_userEmailEventHandler (UserEmailEventHandler.jnew_0))
        (jm_addListener_1 l_userEmailEventHandler (LogUserEmailEventListenerModule.jnew_0))
        (setf l_size (jm_size_0 l_userVector))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_userInterface (jm_get_1 l_userVector l_index))
            (setf l_vector (EmailEventHandlerUtil.jm_getUserEmailEventListenerVector_3 l_abeClientInformation l_userEmailEventNameData l_userInterface))
            (jm_addListener_1 l_userEmailEventHandler l_vector))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_userEmailEventHandler))))

    
(defun EmailEventHandlerUtil.jm_getUserEmailEventListenerVector_3 (l_abeClientInformation l_userEmailEventNameData l_userInterface)
  (let (l_userConfigurationInterface l_userEmailConfigurationInterface l_userEmailEventsConfigurationInterface l_userEmailEventListenerInterface l_vector)
    (cl-block jreturn
        (setf l_userConfigurationInterface (jm_getUserConfigurationInterface_0 l_userInterface))
        (setf l_userEmailConfigurationInterface (jm_getUserEmailConfigurationInterface_0 l_userConfigurationInterface))
        (setf l_userEmailEventsConfigurationInterface (jm_getUserEmailEventsConfigurationInterface_0 l_userEmailConfigurationInterface))
        (setf l_userEmailEventListenerInterface (jm_getEventListener_3 l_userEmailEventsConfigurationInterface l_abeClientInformation l_userEmailEventNameData l_userInterface))
        (setf l_vector (BasicArrayListD.jnew_0))
        (jm_add_1 l_vector l_userEmailEventListenerInterface)
        (cl-return-from jreturn l_vector))))


(JR.classPackage "EmailEventHandlerUtil" "org.allbinary.logic.communication.smtp.event.handler")

