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

(defclass StoreAdminUserEmailEventHandlerSingletons (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_userEmailEventHandlerHashMap :initform nil)))

(defvar StoreAdminUserEmailEventHandlerSingletons.jcell_instance :jnone)
(defun StoreAdminUserEmailEventHandlerSingletons.jstatic_instance ()
  (when (eq StoreAdminUserEmailEventHandlerSingletons.jcell_instance :jnone) (setq StoreAdminUserEmailEventHandlerSingletons.jcell_instance nil) (setq StoreAdminUserEmailEventHandlerSingletons.jcell_instance (StoreAdminUserEmailEventHandlerSingletons.jnew_0)))
  StoreAdminUserEmailEventHandlerSingletons.jcell_instance)
(defun StoreAdminUserEmailEventHandlerSingletons.jset_instance (value) (setq StoreAdminUserEmailEventHandlerSingletons.jcell_instance value))
(gv-define-simple-setter StoreAdminUserEmailEventHandlerSingletons.jstatic_instance StoreAdminUserEmailEventHandlerSingletons.jset_instance)

    
(defun StoreAdminUserEmailEventHandlerSingletons.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (StoreAdminUserEmailEventHandlerSingletons.jstatic_instance)))))

    
(defun StoreAdminUserEmailEventHandlerSingletons.jnew_0 ()
  (let ((this (make-instance 'StoreAdminUserEmailEventHandlerSingletons)))
    (StoreAdminUserEmailEventHandlerSingletons.jinit_0 this)
    this))

(defun StoreAdminUserEmailEventHandlerSingletons.jinit_0 (this)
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
(cl-defmethod jm_getInstance_3 ((this StoreAdminUserEmailEventHandlerSingletons) l_userEmailEventNameData l_abeClientInformation l_storeFrontInterface)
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
            (setf l_userVector (jm_getStoreManagers_1 (UserEntityFactory.jm_getInstance_0) l_storeFrontInterface))
            (setf l_newUserEmailEventHandler (jm_getEventHandler_3 (EmailEventHandlerUtil.jm_getInstance_0) l_abeClientInformation l_userEmailEventNameData l_userVector))
            (jm_put_2 (JR.lexicalField this 'f_userEmailEventHandlerHashMap) l_userEmailEventNameData l_newUserEmailEventHandler)
            (cl-return-from jreturn l_newUserEmailEventHandler))
            (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_EMAILLOGGING))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Returning existing UserEmailEventHandler" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET_INSTANCE))))
            (cl-return-from jreturn l_userEmailEventHandler))))))


(JR.classPackage "StoreAdminUserEmailEventHandlerSingletons" "org.allbinary.logic.communication.smtp.event.handler.factory")

