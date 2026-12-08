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

(defclass AdminUserEmailEventHandlerSingletons (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_userEmailEventHandlerHashMap :initform nil)))

(defvar AdminUserEmailEventHandlerSingletons.jcell_instance :jnone)
(defun AdminUserEmailEventHandlerSingletons.jstatic_instance ()
  (when (eq AdminUserEmailEventHandlerSingletons.jcell_instance :jnone) (setq AdminUserEmailEventHandlerSingletons.jcell_instance nil) (setq AdminUserEmailEventHandlerSingletons.jcell_instance (AdminUserEmailEventHandlerSingletons.jnew_0)))
  AdminUserEmailEventHandlerSingletons.jcell_instance)
(defun AdminUserEmailEventHandlerSingletons.jset_instance (value) (setq AdminUserEmailEventHandlerSingletons.jcell_instance value))
(gv-define-simple-setter AdminUserEmailEventHandlerSingletons.jstatic_instance AdminUserEmailEventHandlerSingletons.jset_instance)

    
(defun AdminUserEmailEventHandlerSingletons.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AdminUserEmailEventHandlerSingletons.jstatic_instance)))))

    
(defun AdminUserEmailEventHandlerSingletons.jnew_0 ()
  (let ((this (make-instance 'AdminUserEmailEventHandlerSingletons)))
    (AdminUserEmailEventHandlerSingletons.jinit_0 this)
    this))

(defun AdminUserEmailEventHandlerSingletons.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_userEmailEventHandlerHashMap) (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
  (let ()
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_EMAILLOGGING))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this AdminUserEmailEventHandlerSingletons) l_abeClientInformation l_userEmailEventNameData)
  (let (l_userEmailEventHandler l_userVector l_newUserEmailEventHandler)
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
            (setf l_userVector (jm_getAdministrators_0 (UserEntityFactory.jm_getInstance_0)))
            (setf l_newUserEmailEventHandler (jm_getEventHandler_3 (EmailEventHandlerUtil.jm_getInstance_0) l_abeClientInformation l_userEmailEventNameData l_userVector))
            (jm_put_2 (JR.lexicalField this 'f_userEmailEventHandlerHashMap) l_userEmailEventNameData l_newUserEmailEventHandler)
            (cl-return-from jreturn l_newUserEmailEventHandler))
            (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_EMAILLOGGING))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Returning existing UserEmailEventHandler" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET_INSTANCE))))
            (cl-return-from jreturn l_userEmailEventHandler))))))


(JR.classPackage "AdminUserEmailEventHandlerSingletons" "org.allbinary.logic.communication.smtp.event.handler.factory")

