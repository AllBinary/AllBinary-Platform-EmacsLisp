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
;;;; package org.allbinary.globals

(defclass WebAppUrlGlobals (UrlGlobalsInterface)
  ((f_path :initform nil)
   (f_isWebappPathSet :initform nil)))

(defun WebAppUrlGlobals.jnew_0 ()
  (let ((this (make-instance 'WebAppUrlGlobals)))
    (WebAppUrlGlobals.jinit_0 this)
    this))

(defun WebAppUrlGlobals.jinit_0 (this)
  (JR.superInit "UrlGlobalsInterface" 0 this)
    
    (setf (slot-value this 'f_isWebappPathSet) nil)
  this)

    
(unless (fboundp 'jm_isTestingMode_0) (cl-defgeneric jm_isTestingMode_0 (this)))
(cl-defmethod jm_isTestingMode_0 ((this WebAppUrlGlobals))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_isTesting_0 (InitInfo.jm_getInstance_0))))))

    
(unless (fboundp 'jm_getWebappPath_0) (cl-defgeneric jm_getWebappPath_0 (this)))
(cl-defmethod jm_getWebappPath_0 ((this WebAppUrlGlobals))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_path)))))

    
(unless (fboundp 'jm_setWebappPath_1) (cl-defgeneric jm_setWebappPath_1 (this p1)))
(cl-defmethod jm_setWebappPath_1 ((this WebAppUrlGlobals) l_path)
  (let ()
    (cl-block jreturn
        (setf l_path l_path)
        (setf (JR.lexicalField this 'f_isWebappPathSet) t))))

    
(unless (fboundp 'jm_getTestHtmlPath_0) (cl-defgeneric jm_getTestHtmlPath_0 (this)))
(cl-defmethod jm_getTestHtmlPath_0 ((this WebAppUrlGlobals))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getTestHtmlPath_0 (InitInfo.jm_getInstance_0))))))

    
(unless (fboundp 'jm_getMainPath_0) (cl-defgeneric jm_getMainPath_0 (this)))
(cl-defmethod jm_getMainPath_0 ((this WebAppUrlGlobals))
  (let (l_mainPath)
    (cl-block jreturn
        (setf l_mainPath (jm_getMainPath_0 (InitInfo.jm_getInstance_0)))
        (if (not (jm_isEmpty_1 (StringValidationUtil.jm_getInstance_0) l_mainPath))
            (progn
            (cl-return-from jreturn l_mainPath))
            (if (JR.lexicalField this 'f_isWebappPathSet)
            (progn
            (cl-return-from jreturn (jm_getWebappPath_0 this)))
            (progn
            (JR.throw (JR.newException "Exception" "Webapp Path is not set"))))))))
(JR.inheritStatics "WebAppUrlGlobals" "UrlGlobalsInterface")


(JR.classPackage "WebAppUrlGlobals" "org.allbinary.globals")

