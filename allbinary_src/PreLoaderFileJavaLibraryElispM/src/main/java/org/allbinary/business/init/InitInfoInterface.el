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
;;;; package org.allbinary.business.init

(defclass InitInfoInterface (JObject)
  ())

(defun InitInfoInterface.jnew_0 ()
  (let ((this (make-instance 'InitInfoInterface)))
    (InitInfoInterface.jinit_0 this)
    this))

(defun InitInfoInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_isTesting_0) (cl-defgeneric jm_isTesting_0 (this)))
(cl-defmethod jm_isTesting_0 ((this InitInfoInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isTesting")))

    
(unless (fboundp 'jm_getTesting_0) (cl-defgeneric jm_getTesting_0 (this)))
(cl-defmethod jm_getTesting_0 ((this InitInfoInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getTesting")))

    
(unless (fboundp 'jm_getTestHtmlPath_0) (cl-defgeneric jm_getTestHtmlPath_0 (this)))
(cl-defmethod jm_getTestHtmlPath_0 ((this InitInfoInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getTestHtmlPath")))

    
(unless (fboundp 'jm_getMainPath_0) (cl-defgeneric jm_getMainPath_0 (this)))
(cl-defmethod jm_getMainPath_0 ((this InitInfoInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getMainPath")))

    
(unless (fboundp 'jm_setTesting_1) (cl-defgeneric jm_setTesting_1 (this p1)))
(cl-defmethod jm_setTesting_1 ((this InitInfoInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setTesting")))

    
(unless (fboundp 'jm_setTestHtmlPath_1) (cl-defgeneric jm_setTestHtmlPath_1 (this p1)))
(cl-defmethod jm_setTestHtmlPath_1 ((this InitInfoInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setTestHtmlPath")))

    
(unless (fboundp 'jm_setMainPath_1) (cl-defgeneric jm_setMainPath_1 (this p1)))
(cl-defmethod jm_setMainPath_1 ((this InitInfoInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setMainPath")))

    
(unless (fboundp 'jm_isTestingValid_1) (cl-defgeneric jm_isTestingValid_1 (this p1)))
(cl-defmethod jm_isTestingValid_1 ((this InitInfoInterface) l_testing)
  (JR.throw (JR.newException "AbstractMethodError" "isTestingValid")))

    
(unless (fboundp 'jm_isTestHtmlPathValid_1) (cl-defgeneric jm_isTestHtmlPathValid_1 (this p1)))
(cl-defmethod jm_isTestHtmlPathValid_1 ((this InitInfoInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "isTestHtmlPathValid")))

    
(unless (fboundp 'jm_isMainPathValid_1) (cl-defgeneric jm_isMainPathValid_1 (this p1)))
(cl-defmethod jm_isMainPathValid_1 ((this InitInfoInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "isMainPathValid")))


(JR.classPackage "InitInfoInterface" "org.allbinary.business.init")

