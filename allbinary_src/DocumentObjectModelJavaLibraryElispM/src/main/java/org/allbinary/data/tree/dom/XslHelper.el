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

;import org.allbinary.data.tree.dom.document.DomDocumentHelper;
(defclass XslHelper (JObject)
  ())

(defvar XslHelper.jcell_instance :jnone)
(defun XslHelper.jstatic_instance ()
  (when (eq XslHelper.jcell_instance :jnone) (setq XslHelper.jcell_instance nil) (setq XslHelper.jcell_instance (XslHelper.jnew_0)))
  XslHelper.jcell_instance)
(defun XslHelper.jset_instance (value) (setq XslHelper.jcell_instance value))
(gv-define-simple-setter XslHelper.jstatic_instance XslHelper.jset_instance)

    
(defun XslHelper.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (XslHelper.jstatic_instance)))))

    
(defun XslHelper.jnew_0 ()
  (let ((this (make-instance 'XslHelper)))
    (XslHelper.jinit_0 this)
    this))

(defun XslHelper.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(JR.defmethod jm_translate_3 ((this XslHelper) l_xsltStreamSource l_xmlStreamSource l_streamResult)
  (JR.overload (list
    (list (lambda ( l_xsltStreamSource l_xmlStreamSource l_streamResult) 
  (let (l_transformerFactory l_transformer)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_transformerFactory (TransformerFactory.jm_newInstance_0))
            (setf l_transformer (jm_newTransformer_1 l_transformerFactory l_xsltStreamSource))
            (jm_transform_2 l_transformer l_xmlStreamSource l_streamResult)
            (cl-return-from jreturn (jm_getOutputStream_0 l_streamResult))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught))))))))) (list "L:StreamSource" "L:StreamSource" "L:StreamResult"))
    (list (lambda ( l_resolver l_xsltStreamSource l_xmlStreamSource) 
  (let (l_outputStream)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_outputStream (ByteArrayOutputStream.jnew_0))
            (cl-return-from jreturn (jm_toString_0 (jm_translate_4 this l_resolver l_xsltStreamSource l_xmlStreamSource (StreamResult.jnew_1 l_outputStream))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught))))))))) (list "L:URIResolver" "L:StreamSource" "L:StreamSource"))) l_xsltStreamSource l_xmlStreamSource l_streamResult))

    
(unless (fboundp 'jm_translate_4) (cl-defgeneric jm_translate_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_translate_4 ((this XslHelper) l_resolver l_xsltStreamSource l_xmlStreamSource l_streamResult)
  (let (l_tFactory l_transformer)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_tFactory (TransformerFactory.jm_newInstance_0))
            (jm_setURIResolver_1 l_tFactory l_resolver)
            (setf l_transformer (jm_newTransformer_1 l_tFactory l_xsltStreamSource))
            (jm_transform_2 l_transformer l_xmlStreamSource l_streamResult)
            (cl-return-from jreturn (jm_getOutputStream_0 l_streamResult))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_translateTemplate_2) (cl-defgeneric jm_translateTemplate_2 (this p1 p2)))
(cl-defmethod jm_translateTemplate_2 ((this XslHelper) l_templates l_xmlStreamSource)
  (let (l_outputStream l_streamResult)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_outputStream (ByteArrayOutputStream.jnew_0))
            (setf l_streamResult (StreamResult.jnew_1 l_outputStream))
            (jm_transform_2 (jm_newTransformer_0 l_templates) l_xmlStreamSource l_streamResult)
            (cl-return-from jreturn (JR.toString (jm_getOutputStream_0 l_streamResult)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(JR.defmethod jm_translate_2 ((this XslHelper) l_xsltStreamSource l_xmlDocument)
  (JR.overload (list
    (list (lambda ( l_xsltStreamSource l_xmlDocument) 
  (let (l_outputStream)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_outputStream (ByteArrayOutputStream.jnew_0))
            (cl-return-from jreturn (jm_toString_0 (jm_translate_3 this l_xsltStreamSource (StreamSource.jnew_1 (StringBufferInputStream.jnew_1 (XmlDocumentHelper.jm_toString_1 l_xmlDocument))) (StreamResult.jnew_1 l_outputStream))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught))))))))) (list "L:StreamSource" "L:Document"))
    (list (lambda ( l_xsltStreamSource l_xmlStreamSource) 
  (let (l_outputStream)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_outputStream (ByteArrayOutputStream.jnew_0))
            (cl-return-from jreturn (jm_toString_0 (jm_translate_3 this l_xsltStreamSource l_xmlStreamSource (StreamResult.jnew_1 l_outputStream))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught))))))))) (list "L:StreamSource" "L:StreamSource"))) l_xsltStreamSource l_xmlDocument))

    
    
    
(unless (fboundp 'jm_export_3) (cl-defgeneric jm_export_3 (this p1 p2 p3)))
(cl-defmethod jm_export_3 ((this XslHelper) l_outputFile l_xsltFilePath l_xmlDocument)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_createNewFile_0 l_outputFile)
            (jm_translate_3 this (StreamSource.jnew_1 l_xsltFilePath) (StreamSource.jnew_1 (StringBufferInputStream.jnew_1 (XmlDocumentHelper.jm_toString_1 l_xmlDocument))) (StreamResult.jnew_1 l_outputFile))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "XslHelper" "org.allbinary.data.tree.dom")

