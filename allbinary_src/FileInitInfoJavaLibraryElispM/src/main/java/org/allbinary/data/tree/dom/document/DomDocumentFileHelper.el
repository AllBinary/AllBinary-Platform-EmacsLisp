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

(defclass DomDocumentFileHelper (JObject)
  ())

    
(defun DomDocumentFileHelper.jnew_0 ()
  (let ((this (make-instance 'DomDocumentFileHelper)))
    (DomDocumentFileHelper.jinit_0 this)
    this))

(defun DomDocumentFileHelper.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun DomDocumentFileHelper.jm_createDocument_1 (l_xmlFile)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (cl-return-from jreturn (DomDocumentHelper.jm_create_1 (AbFileInputStream.jm_createFromAbFile_1 l_xmlFile)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(defun DomDocumentFileHelper.jm_save_2 (l_file l_document)
  (let (l_dataOutputStream l_copyTransformerFactory l_copyTransformer l_domSource l_streamResult)
    (cl-block jreturn
        (setf l_dataOutputStream nil)
        (unwind-protect (condition-case jcaught (progn
            (setf l_copyTransformerFactory (TransformerFactory.jm_newInstance_0))
            (setf l_copyTransformer (jm_newTransformer_0 l_copyTransformerFactory))
            (setf l_domSource (DOMSource.jnew_1 l_document))
            (if (jm_isFile_0 l_file)
                (progn
                (jm_delete_0 l_file)))
            (jm_createNewFile_0 l_file)
            (setf l_dataOutputStream (jm_getInstanceForAbFile_1 (DataOutputStreamFactory.jm_getInstance_0) l_file))
            (setf l_streamResult (StreamResult.jnew_1 l_dataOutputStream))
            (jm_transform_2 l_copyTransformer l_domSource l_streamResult)
            (jm_flush_0 l_dataOutputStream)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught))))))
            (progn
            (jm_close_1 (StreamUtil.jm_getInstance_0) l_dataOutputStream))))))


(JR.classPackage "DomDocumentFileHelper" "org.allbinary.data.tree.dom.document")

