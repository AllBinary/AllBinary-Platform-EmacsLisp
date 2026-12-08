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
;;;; package org.allbinary.logic.visual.transform.info

(defclass TransformInfoHttpContext (TransformInfoHttp)
  ((f_logUtil :initform nil)))

    
(defun TransformInfoHttpContext.jnew_3 (l_databaseHashMap l_propertiesHashMap l_pageContext)
  (let ((this (make-instance 'TransformInfoHttpContext)))
    (TransformInfoHttpContext.jinit_3 this l_databaseHashMap l_propertiesHashMap l_pageContext)
    this))

(defun TransformInfoHttpContext.jinit_3 (this l_databaseHashMap l_propertiesHashMap l_pageContext)
  (let (l_stringBuffer)
    (cl-block jreturn
        (progn (JR.superInit "TransformInfoHttp" 3 this l_databaseHashMap l_propertiesHashMap l_pageContext)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0)) nil)
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer "Database HashMap: ")
            (jm_append_1 l_stringBuffer (jm_toString_0 l_databaseHashMap))
            (jm_append_1 l_stringBuffer (JR.unescape "\\nProperties HashMap: "))
            (jm_append_1 l_stringBuffer (jm_toString_0 l_propertiesHashMap))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))
        (jm_setStoreName_1 this (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))))
  this)

    
(defun TransformInfoHttpContext.jnew_2 (l_propertiesHashMap l_pageContext)
  (let ((this (make-instance 'TransformInfoHttpContext)))
    (TransformInfoHttpContext.jinit_2 this l_propertiesHashMap l_pageContext)
    this))

(defun TransformInfoHttpContext.jinit_2 (this l_propertiesHashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "TransformInfoHttp" 2 this l_propertiesHashMap l_pageContext)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0)) nil)
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Properties HashMap: " (jm_toString_0 l_propertiesHashMap)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))
        (jm_setStoreName_1 this (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))))
  this)

    
(unless (fboundp 'jm_getPath_0) (cl-defgeneric jm_getPath_0 (this)))
(cl-defmethod jm_getPath_0 ((this TransformInfoHttpContext))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (URLGLOBALS.jm_getMainPath_0))
        (jm_append_1 l_stringBuffer (slot-value (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0) 'f_XSLPATH))
        (jm_append_1 l_stringBuffer (slot-value (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0) 'f_INSTALLPATH))
        (jm_append_1 l_stringBuffer (jm_getStoreName_0 this))
        (jm_append_1 l_stringBuffer (slot-value (AbPathData.jm_getInstance_0) 'f_SEPARATOR))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_getTemplateFilePath_0) (cl-defgeneric jm_getTemplateFilePath_0 (this)))
(cl-defmethod jm_getTemplateFilePath_0 ((this TransformInfoHttpContext))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AbPath.jnew_2 (jm_getPath_0 this) (jm_getTemplateFile_0 this))))))

    
(unless (fboundp 'jm_getObjectConfigFilePath_0) (cl-defgeneric jm_getObjectConfigFilePath_0 (this)))
(cl-defmethod jm_getObjectConfigFilePath_0 ((this TransformInfoHttpContext))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AbPath.jnew_2 (jm_getPath_0 this) (jm_getObjectConfigFile_0 this))))))

    
(unless (fboundp 'jm_getDataFilePath_0) (cl-defgeneric jm_getDataFilePath_0 (this)))
(cl-defmethod jm_getDataFilePath_0 ((this TransformInfoHttpContext))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AbPath.jnew_2 (jm_getPath_0 this) (jm_getDataFile_0 this))))))
(JR.inheritStatics "TransformInfoHttpContext" "TransformInfoHttp")


(JR.classPackage "TransformInfoHttpContext" "org.allbinary.logic.visual.transform.info")

