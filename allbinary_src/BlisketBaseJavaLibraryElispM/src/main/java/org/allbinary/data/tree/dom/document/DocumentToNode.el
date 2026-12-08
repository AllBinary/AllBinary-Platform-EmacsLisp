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
;;;; package org.allbinary.data.tree.dom.document

(defclass DocumentToNode (JObject)
  ())

(defvar DocumentToNode.jcell_XMLROOT :jnone)
(defun DocumentToNode.jstatic_XMLROOT ()
  (when (eq DocumentToNode.jcell_XMLROOT :jnone) (setq DocumentToNode.jcell_XMLROOT nil) (setq DocumentToNode.jcell_XMLROOT (JR.unescape "<?xml version=\\\"1.0\\\" encoding=\\\"UTF-8\\\"?>")))
  DocumentToNode.jcell_XMLROOT)
(defun DocumentToNode.jset_XMLROOT (value) (setq DocumentToNode.jcell_XMLROOT value))
(gv-define-simple-setter DocumentToNode.jstatic_XMLROOT DocumentToNode.jset_XMLROOT)

(defvar DocumentToNode.jcell_XMLROOTSTART :jnone)
(defun DocumentToNode.jstatic_XMLROOTSTART ()
  (when (eq DocumentToNode.jcell_XMLROOTSTART :jnone) (setq DocumentToNode.jcell_XMLROOTSTART nil) (setq DocumentToNode.jcell_XMLROOTSTART "<?xml"))
  DocumentToNode.jcell_XMLROOTSTART)
(defun DocumentToNode.jset_XMLROOTSTART (value) (setq DocumentToNode.jcell_XMLROOTSTART value))
(gv-define-simple-setter DocumentToNode.jstatic_XMLROOTSTART DocumentToNode.jset_XMLROOTSTART)

(defvar DocumentToNode.jcell_XMLROOTEND :jnone)
(defun DocumentToNode.jstatic_XMLROOTEND ()
  (when (eq DocumentToNode.jcell_XMLROOTEND :jnone) (setq DocumentToNode.jcell_XMLROOTEND nil) (setq DocumentToNode.jcell_XMLROOTEND "?>"))
  DocumentToNode.jcell_XMLROOTEND)
(defun DocumentToNode.jset_XMLROOTEND (value) (setq DocumentToNode.jcell_XMLROOTEND value))
(gv-define-simple-setter DocumentToNode.jstatic_XMLROOTEND DocumentToNode.jset_XMLROOTEND)

(defvar DocumentToNode.jcell_XMLJSPROOTSTART :jnone)
(defun DocumentToNode.jstatic_XMLJSPROOTSTART ()
  (when (eq DocumentToNode.jcell_XMLJSPROOTSTART :jnone) (setq DocumentToNode.jcell_XMLJSPROOTSTART nil) (setq DocumentToNode.jcell_XMLJSPROOTSTART "<jsp:root"))
  DocumentToNode.jcell_XMLJSPROOTSTART)
(defun DocumentToNode.jset_XMLJSPROOTSTART (value) (setq DocumentToNode.jcell_XMLJSPROOTSTART value))
(gv-define-simple-setter DocumentToNode.jstatic_XMLJSPROOTSTART DocumentToNode.jset_XMLJSPROOTSTART)

(defvar DocumentToNode.jcell_XMLEND :jnone)
(defun DocumentToNode.jstatic_XMLEND ()
  (when (eq DocumentToNode.jcell_XMLEND :jnone) (setq DocumentToNode.jcell_XMLEND nil) (setq DocumentToNode.jcell_XMLEND ">"))
  DocumentToNode.jcell_XMLEND)
(defun DocumentToNode.jset_XMLEND (value) (setq DocumentToNode.jcell_XMLEND value))
(gv-define-simple-setter DocumentToNode.jstatic_XMLEND DocumentToNode.jset_XMLEND)

(defvar DocumentToNode.jcell_XMLJSPROOTENDSTART :jnone)
(defun DocumentToNode.jstatic_XMLJSPROOTENDSTART ()
  (when (eq DocumentToNode.jcell_XMLJSPROOTENDSTART :jnone) (setq DocumentToNode.jcell_XMLJSPROOTENDSTART nil) (setq DocumentToNode.jcell_XMLJSPROOTENDSTART "</jsp:root"))
  DocumentToNode.jcell_XMLJSPROOTENDSTART)
(defun DocumentToNode.jset_XMLJSPROOTENDSTART (value) (setq DocumentToNode.jcell_XMLJSPROOTENDSTART value))
(gv-define-simple-setter DocumentToNode.jstatic_XMLJSPROOTENDSTART DocumentToNode.jset_XMLJSPROOTENDSTART)

    
(defun DocumentToNode.jnew_0 ()
  (let ((this (make-instance 'DocumentToNode)))
    (DocumentToNode.jinit_0 this)
    this))

(defun DocumentToNode.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun DocumentToNode.jm_convertDocumentToNodeString_1 (l_documentString)
  (let (l_replaceXmlRoot)
    (cl-block jreturn
        (setf l_documentString (DocumentToNode.jm_remove_3 l_documentString (DocumentToNode.jstatic_XMLJSPROOTSTART) (DocumentToNode.jstatic_XMLEND)))
        (setf l_documentString (DocumentToNode.jm_remove_3 l_documentString (DocumentToNode.jstatic_XMLJSPROOTENDSTART) (DocumentToNode.jstatic_XMLEND)))
        (setf l_replaceXmlRoot (Replace.jnew_2 (DocumentToNode.jstatic_XMLROOT) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))
        (cl-return-from jreturn (jm_all_1 l_replaceXmlRoot l_documentString)))))

    
(defun DocumentToNode.jm_removeXmlDefinitionFromDocumentString_1 (l_documentString)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (DocumentToNode.jm_remove_3 l_documentString (DocumentToNode.jstatic_XMLROOTSTART) (DocumentToNode.jstatic_XMLROOTEND))))))

    
(defun DocumentToNode.jm_remove_3 (l_documentString l_start l_end)
  (let (l_startIndex l_endIndex l_startString l_resultString)
    (cl-block jreturn
        (setf l_startIndex 0)
        (cl-block jbreak (while (not (eq (setf l_startIndex (JR.indexOf l_documentString l_start)) (JR.i32 (- 1))))
                (cl-block jcontinue
            (if (>= l_startIndex 0)
                (progn
                (setf l_endIndex (JR.indexOf l_documentString l_end l_startIndex))
                (if (>= l_endIndex 0)
                    (progn
                    (setf l_startString (JR.substring l_documentString 0 l_startIndex))
                    (setf l_resultString (JR.substring l_documentString (JR.i32 (+ l_endIndex 1))))
                    (cl-return-from jreturn (JR.concat l_startString l_resultString)))))))))
        (cl-return-from jreturn l_documentString))))


(JR.classPackage "DocumentToNode" "org.allbinary.data.tree.dom.document")

