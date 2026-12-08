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
;;;; package org.allbinary.business.user.commerce.money.tax

(defclass TaxFactory (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_TAXATIONFILENAME :initform nil)))

(defvar TaxFactory.jcell_instance :jnone)
(defun TaxFactory.jstatic_instance ()
  (when (eq TaxFactory.jcell_instance :jnone) (setq TaxFactory.jcell_instance nil) (setq TaxFactory.jcell_instance (TaxFactory.jnew_0)))
  TaxFactory.jcell_instance)
(defun TaxFactory.jset_instance (value) (setq TaxFactory.jcell_instance value))
(gv-define-simple-setter TaxFactory.jstatic_instance TaxFactory.jset_instance)

    
(defun TaxFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TaxFactory.jstatic_instance)))))

    
(defun TaxFactory.jnew_0 ()
  (let ((this (make-instance 'TaxFactory)))
    (TaxFactory.jinit_0 this)
    this))

(defun TaxFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_TAXATIONFILENAME) "taxationMethod.xml")
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this TaxFactory) l_abeClientInformation l_storeFrontInterface)
  (let (l_stringBuffer l_abPath l_transformInfoObjectConfigData l_data l_document l_taxNameNodeList l_node l_nodeList l_classNameNode l_className l_index)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (URLGLOBALS.jm_getMainPath_0))
        (jm_append_1 l_stringBuffer (slot-value (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0) 'f_XSLPATH))
        (jm_append_1 l_stringBuffer (jm_getName_0 l_storeFrontInterface))
        (jm_append_1 l_stringBuffer (slot-value (AbPathData.jm_getInstance_0) 'f_SEPARATOR))
        (jm_append_1 l_stringBuffer "generic")
        (jm_append_1 l_stringBuffer (slot-value (AbPathData.jm_getInstance_0) 'f_SEPARATOR))
        (jm_append_1 l_stringBuffer "taxes")
        (jm_append_1 l_stringBuffer (slot-value (AbPathData.jm_getInstance_0) 'f_SEPARATOR))
        (setf l_abPath (AbPath.jnew_2 (jm_toString_0 l_stringBuffer) (JR.lexicalField this 'f_TAXATIONFILENAME)))
        (setf l_transformInfoObjectConfigData (TransformInfoObjectConfigData.jm_getInstance_0))
        (setf l_data (jm_get_1 (CryptFileReader.jnew_2 (slot-value l_transformInfoObjectConfigData 'f_UNCRYPTED_EXTENSION) (slot-value l_transformInfoObjectConfigData 'f_ENCRYPTED_EXTENSION)) l_abPath))
        (setf l_document (DomDocumentHelper.jm_create_1 l_data))
        (setf l_taxNameNodeList (jm_getElementsByTagName_1 l_document (TaxData.jstatic_NAME)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (jm_getLength_0 l_taxNameNodeList))
                (cl-block jcontinue
            (setf l_node (jm_item_1 l_taxNameNodeList l_index))
            (setf l_nodeList (jm_getChildNodes_0 l_node))
            (if (not (null l_nodeList))
                (progn
                (setf l_classNameNode (DomSearchHelper.jm_getNode_2 (DynamicObjectData.jstatic_NAME) l_nodeList))
                (if (not (null l_classNameNode))
                    (progn
                    (setf l_className (DomNodeHelper.jm_getTextNodeValue_1 l_classNameNode))
                    (cl-return-from jreturn (jm_getInstance_2 (AbeFactory.jm_getInstance_0) l_abeClientInformation l_className)))
                    (progn
                    (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAX))
                        (progn
                        (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Class Node Null" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET_INSTANCE)))))))
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAX))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Tax Name Node Node Children" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET_INSTANCE)))))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn (SimpleStateTaxModule.jnew_0)))))


(JR.classPackage "TaxFactory" "org.allbinary.business.user.commerce.money.tax")

