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
;;;; package org.allbinary.data.tree.dom

(defclass ContextUriResolver (JObject)
  ((f_logUtil :initform nil)
   (f_uriResolverStrings :initform nil)
   (f_basicURIResolver :initform nil)))

(JR.registerInterfaces (quote ContextUriResolver) (quote (URIResolver )))

    
(defun ContextUriResolver.jnew_1 (l_basicURIResolver)
  (let ((this (make-instance 'ContextUriResolver)))
    (ContextUriResolver.jinit_1 this l_basicURIResolver)
    this))

(defun ContextUriResolver.jinit_1 (this l_basicURIResolver)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_uriResolverStrings) (URIResolverStrings.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_basicURIResolver) l_basicURIResolver)))
  this)

    
(unless (fboundp 'jm_resolve_2) (cl-defgeneric jm_resolve_2 (this p1 p2)))
(cl-defmethod jm_resolve_2 ((this ContextUriResolver) l_href l_base)
  (let (l_stringBuffer l_fileAbPath)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer (URLGLOBALS.jm_getMainPath_0))
            (jm_append_1 l_stringBuffer (slot-value (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0) 'f_XSLPATH))
            (jm_append_1 l_stringBuffer (slot-value (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0) 'f_INSTALLPATH))
            (jm_append_1 l_stringBuffer (slot-value (AbPathData.jm_getInstance_0) 'f_SEPARATOR))
            (jm_append_1 l_stringBuffer l_href)
            (setf l_fileAbPath (AbFilePath.jnew_1 (jm_toString_0 l_stringBuffer)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_XMLLOGGING))
                (progn
                (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
                (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_uriResolverStrings) 'f_ATTEMPT))
                (jm_append_1 l_stringBuffer l_href)
                (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_uriResolverStrings) 'f_BASE))
                (jm_append_1 l_stringBuffer l_base)
                (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_uriResolverStrings) 'f_NEW_PATH))
                (jm_append_1 l_stringBuffer (jm_toString_0 l_fileAbPath))
                (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_uriResolverStrings) 'f_NOTE))
                (jm_append_1 l_stringBuffer (slot-value (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0) 'f_XSLPATH))
                (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_uriResolverStrings) 'f_URL_GLOBAL))
                (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_uriResolverStrings) 'f_REQUIRED_EXTENSION))
                (jm_append_1 l_stringBuffer (jm_getExtension_0 (JR.lexicalField this 'f_basicURIResolver)))
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (slot-value (JR.lexicalField this 'f_uriResolverStrings) 'f_RESOLVE))))
            (cl-return-from jreturn (StreamSource.jnew_1 (jm_getInputStream_1 (CryptFileReader.jnew_2 (slot-value (TransformInfoTemplateData.jm_getInstance_0) 'f_UNCRYPTED_EXTENSION) (slot-value (TransformInfoTemplateData.jm_getInstance_0) 'f_ENCRYPTED_EXTENSION)) l_fileAbPath)))) (error (cond
 ((JR.catchMatches jcaught (quote (TransformerException ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e)))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw (TransformerException.jnew_1 l_e)))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this ContextUriResolver))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (cl-return-from jreturn (JR.concat (JR.concat (URLGLOBALS.jm_getMainPath_0) (slot-value (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0) 'f_INSTALLPATH)) (slot-value (JR.lexicalField this 'f_uriResolverStrings) 'f_IMPORT_URL)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (cl-return-from jreturn "ContextUriResolver - Does not work without webapp path should be changed"))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "ContextUriResolver" "URIResolver")


(JR.classPackage "ContextUriResolver" "org.allbinary.data.tree.dom")

