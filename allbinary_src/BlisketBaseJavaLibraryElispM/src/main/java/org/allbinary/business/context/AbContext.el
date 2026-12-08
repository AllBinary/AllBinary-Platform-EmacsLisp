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
;;;; package org.allbinary.business.context

(defclass AbContext (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_propertiesHashMap :initform nil)
   (f_pageContext :initform nil)))

    
(defun AbContext.jnew_2 (l_propertiesHashMap l_pageContext)
  (let ((this (make-instance 'AbContext)))
    (AbContext.jinit_2 this l_propertiesHashMap l_pageContext)
    this))

(defun AbContext.jinit_2 (this l_propertiesHashMap l_pageContext)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
  (let ()
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Properties HashMap: " (jm_toString_0 l_propertiesHashMap)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))
        (setf (JR.lexicalField this 'f_propertiesHashMap) l_propertiesHashMap)
        (setf (JR.lexicalField this 'f_pageContext) l_pageContext)))
  this)

    
(unless (fboundp 'jm_getWeblisketSession_0) (cl-defgeneric jm_getWeblisketSession_0 (this)))
(cl-defmethod jm_getWeblisketSession_0 ((this AbContext))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (WeblisketSession.jnew_2 (JR.lexicalField this 'f_propertiesHashMap) (JR.lexicalField this 'f_pageContext))))))

    
(unless (fboundp 'jm_getPageContext_0) (cl-defgeneric jm_getPageContext_0 (this)))
(cl-defmethod jm_getPageContext_0 ((this AbContext))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_pageContext)))))

    
(unless (fboundp 'jm_getPropertiesHashMap_0) (cl-defgeneric jm_getPropertiesHashMap_0 (this)))
(cl-defmethod jm_getPropertiesHashMap_0 ((this AbContext))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_propertiesHashMap)))))


(JR.classPackage "AbContext" "org.allbinary.business.context")

