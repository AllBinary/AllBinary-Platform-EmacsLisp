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
;;;; package org.allbinary.logic.communication.smtp.event.handler.factory

(defclass UserEmailEventHandlerSingletons (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_userEmailEventHandlerHashMap :initform nil)))

(defvar UserEmailEventHandlerSingletons.jcell_instance :jnone)
(defun UserEmailEventHandlerSingletons.jstatic_instance ()
  (when (eq UserEmailEventHandlerSingletons.jcell_instance :jnone) (setq UserEmailEventHandlerSingletons.jcell_instance nil) (setq UserEmailEventHandlerSingletons.jcell_instance (UserEmailEventHandlerSingletons.jnew_0)))
  UserEmailEventHandlerSingletons.jcell_instance)
(defun UserEmailEventHandlerSingletons.jset_instance (value) (setq UserEmailEventHandlerSingletons.jcell_instance value))
(gv-define-simple-setter UserEmailEventHandlerSingletons.jstatic_instance UserEmailEventHandlerSingletons.jset_instance)

    
(defun UserEmailEventHandlerSingletons.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (UserEmailEventHandlerSingletons.jstatic_instance)))))

    
(defun UserEmailEventHandlerSingletons.jnew_0 ()
  (let ((this (make-instance 'UserEmailEventHandlerSingletons)))
    (UserEmailEventHandlerSingletons.jinit_0 this)
    this))

(defun UserEmailEventHandlerSingletons.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_userEmailEventHandlerHashMap) (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
  (let ()
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_EMAILLOGGING))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))))
  this)

    
(unless (fboundp 'jm_getInstance_3) (cl-defgeneric jm_getInstance_3 (this p1 p2 p3)))
(cl-defmethod jm_getInstance_3 ((this UserEmailEventHandlerSingletons) l_abeClientInformation l_userEmailEventNameData l_userInterface)
  (let (l_userEmailEventHandler l_newUserEmailEventHandler l_vector)
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_EMAILLOGGING))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET_INSTANCE))))
        (setf l_userEmailEventHandler (jm_get_1 (JR.lexicalField this 'f_userEmailEventHandlerHashMap) l_userEmailEventNameData))
        (if (null l_userEmailEventHandler)
            (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_EMAILLOGGING))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Creating New Named UserEmailEventHandler" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET_INSTANCE))))
            (setf l_newUserEmailEventHandler (UserEmailEventHandler.jnew_0))
            (setf l_vector (EmailEventHandlerUtil.jm_getUserEmailEventListenerVector_3 l_abeClientInformation l_userEmailEventNameData l_userInterface))
            (jm_addListener_1 l_newUserEmailEventHandler l_vector)
            (jm_addListener_1 l_newUserEmailEventHandler (LogUserEmailEventListenerModule.jnew_0))
            (jm_put_2 (JR.lexicalField this 'f_userEmailEventHandlerHashMap) l_userEmailEventNameData l_newUserEmailEventHandler)
            (cl-return-from jreturn l_newUserEmailEventHandler))
            (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_EMAILLOGGING))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Returning existing UserEmailEventHandler" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET_INSTANCE))))
            (cl-return-from jreturn l_userEmailEventHandler))))))


(JR.classPackage "UserEmailEventHandlerSingletons" "org.allbinary.logic.communication.smtp.event.handler.factory")

