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
;;;; package org.allbinary.logic.visual.transform

(defclass AbTransformer (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_transformInfoInterface :initform nil)
   (f_inputStream :initform nil)
   (f_uriResolver :initform nil)))

(JR.registerInterfaces (quote AbTransformer) (quote (BasicTransformerInterface )))

    
(defun AbTransformer.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'AbTransformer)))
    (AbTransformer.jinit_1 this l_transformInfoInterface)
    this))

(defun AbTransformer.jinit_1 (this l_transformInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_transformInfoInterface) l_transformInfoInterface)))
  this)

    
(unless (fboundp 'jm_getTransformInfoInterface_0) (cl-defgeneric jm_getTransformInfoInterface_0 (this)))
(cl-defmethod jm_getTransformInfoInterface_0 ((this AbTransformer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_transformInfoInterface)))))

    
(unless (fboundp 'jm_setInputStream_1) (cl-defgeneric jm_setInputStream_1 (this p1)))
(cl-defmethod jm_setInputStream_1 ((this AbTransformer) l_inputStream)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_inputStream) l_inputStream))))

    
(unless (fboundp 'jm_setURIResolver_1) (cl-defgeneric jm_setURIResolver_1 (this p1)))
(cl-defmethod jm_setURIResolver_1 ((this AbTransformer) l_uriResolver)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_uriResolver) l_uriResolver))))

    
(unless (fboundp 'jm_getInputStream_0) (cl-defgeneric jm_getInputStream_0 (this)))
(cl-defmethod jm_getInputStream_0 ((this AbTransformer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_inputStream)))))

    
(unless (fboundp 'jm_getURIResolver_0) (cl-defgeneric jm_getURIResolver_0 (this)))
(cl-defmethod jm_getURIResolver_0 ((this AbTransformer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_uriResolver)))))

    
(unless (fboundp 'jm_getStreamSource_0) (cl-defgeneric jm_getStreamSource_0 (this)))
(cl-defmethod jm_getStreamSource_0 ((this AbTransformer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (StreamSource.jnew_1 (jm_getInputStream_0 this))))))

    
(unless (fboundp 'jm_translate_1) (cl-defgeneric jm_translate_1 (this p1)))
(cl-defmethod jm_translate_1 ((this AbTransformer) l_xmlDocumentStr)
  (let (l_result l_transformInfoObjectConfigGeneratorInterface)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_XMLLOGGING))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.unescape "xml: \\n") l_xmlDocumentStr) this "translate(String xmlDocumentStr)")))
            (if (null (jm_getURIResolver_0 this))
                (progn
                (JR.throw (JR.newException "Exception" "No URIResolver"))))
            (setf l_result (jm_translate_3 (XslHelper.jm_getInstance_0) (jm_getURIResolver_0 this) (StreamSource.jnew_1 (jm_getInputStream_0 this)) (StreamSource.jnew_1 (StringBufferInputStream.jnew_1 l_xmlDocumentStr))))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_XSLLOGGING))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "translated xml: " l_result) this "translate(String xmlDocumentStr)")))
            (setf l_transformInfoObjectConfigGeneratorInterface (jm_getInstance_1 (TransformInfoObjectConfigGeneratorFactory.jm_getInstance_0) (jm_getTransformInfoInterface_0 this)))
            (cl-return-from jreturn (jm_process_1 l_transformInfoObjectConfigGeneratorInterface l_result))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (jm_log_0 (JR.lexicalField this 'f_transformInfoInterface)) this "translate(document)" l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "AbTransformer" "BasicTransformerInterface")


(JR.classPackage "AbTransformer" "org.allbinary.logic.visual.transform")

