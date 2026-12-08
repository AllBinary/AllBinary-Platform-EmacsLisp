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
;;;; package org.allbinary.business.user.commerce.shipping

(defclass ShippingMethodsFactory (JObject)
  ((f_defaultShippingMethodInterface :initform nil)
   (f_document :initform nil)
   (f_shippingVector :initform nil)))

(defvar ShippingMethodsFactory.jclinit_state nil)
(defun ShippingMethodsFactory.jclinit ()
  (unless ShippingMethodsFactory.jclinit_state
    (setf ShippingMethodsFactory.jclinit_state t)
    (ShippingMethodsFactory.jinitializer))
  nil)

(defvar ShippingMethodsFactory.jcell_SHIPPINGMETHODSFILEPATHSTRING :jnone)
(defun ShippingMethodsFactory.jstatic_SHIPPINGMETHODSFILEPATHSTRING ()
  (ShippingMethodsFactory.jclinit)
  (when (eq ShippingMethodsFactory.jcell_SHIPPINGMETHODSFILEPATHSTRING :jnone) (setq ShippingMethodsFactory.jcell_SHIPPINGMETHODSFILEPATHSTRING nil) (setq ShippingMethodsFactory.jcell_SHIPPINGMETHODSFILEPATHSTRING nil))
  ShippingMethodsFactory.jcell_SHIPPINGMETHODSFILEPATHSTRING)
(defun ShippingMethodsFactory.jset_SHIPPINGMETHODSFILEPATHSTRING (value)
  (ShippingMethodsFactory.jclinit) (setq ShippingMethodsFactory.jcell_SHIPPINGMETHODSFILEPATHSTRING value))
(gv-define-simple-setter ShippingMethodsFactory.jstatic_SHIPPINGMETHODSFILEPATHSTRING ShippingMethodsFactory.jset_SHIPPINGMETHODSFILEPATHSTRING)

(defvar ShippingMethodsFactory.jcell_SHIPPINGMETHODSFILENAME :jnone)
(defun ShippingMethodsFactory.jstatic_SHIPPINGMETHODSFILENAME ()
  (ShippingMethodsFactory.jclinit)
  (when (eq ShippingMethodsFactory.jcell_SHIPPINGMETHODSFILENAME :jnone) (setq ShippingMethodsFactory.jcell_SHIPPINGMETHODSFILENAME nil) (setq ShippingMethodsFactory.jcell_SHIPPINGMETHODSFILENAME "shippingMethods.xml"))
  ShippingMethodsFactory.jcell_SHIPPINGMETHODSFILENAME)
(defun ShippingMethodsFactory.jset_SHIPPINGMETHODSFILENAME (value)
  (ShippingMethodsFactory.jclinit) (setq ShippingMethodsFactory.jcell_SHIPPINGMETHODSFILENAME value))
(gv-define-simple-setter ShippingMethodsFactory.jstatic_SHIPPINGMETHODSFILENAME ShippingMethodsFactory.jset_SHIPPINGMETHODSFILENAME)

    
(defun ShippingMethodsFactory.jinitializer ()
  (let (l_stringBuffer l_sep)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (setf l_sep (slot-value (AbPathData.jm_getInstance_0) 'f_SEPARATOR))
        (jm_append_1 l_stringBuffer l_sep)
        (jm_append_1 l_stringBuffer "generic")
        (jm_append_1 l_stringBuffer l_sep)
        (jm_append_1 l_stringBuffer "shipping")
        (jm_append_1 l_stringBuffer l_sep)
        (setf (ShippingMethodsFactory.jstatic_SHIPPINGMETHODSFILEPATHSTRING) (jm_toString_0 l_stringBuffer)))))

    
(defun ShippingMethodsFactory.jnew_2 (l_abeClientInformation l_storeFrontInterface)
  (ShippingMethodsFactory.jclinit)
  (let ((this (make-instance 'ShippingMethodsFactory)))
    (ShippingMethodsFactory.jinit_2 this l_abeClientInformation l_storeFrontInterface)
    this))

(defun ShippingMethodsFactory.jinit_2 (this l_abeClientInformation l_storeFrontInterface)
    
    
    
  (let (l_stringBuffer l_sep l_abPath l_data l_nodeList l_node l_shippingMethodNodeChildren l_shippingMethodNameNode l_classNameNode l_shippingMethodClassName l_shippingMethodInterface l_defaultShippingMethodNameNode l_defaultShippingMethodNameNodeValue l_index)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (setf l_sep (slot-value (AbPathData.jm_getInstance_0) 'f_SEPARATOR))
        (jm_append_1 l_stringBuffer (URLGLOBALS.jm_getMainPath_0))
        (jm_append_1 l_stringBuffer (slot-value (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0) 'f_XSLPATH))
        (jm_append_1 l_stringBuffer (jm_getName_0 l_storeFrontInterface))
        (jm_append_1 l_stringBuffer l_sep)
        (jm_append_1 l_stringBuffer (ShippingMethodsFactory.jstatic_SHIPPINGMETHODSFILEPATHSTRING))
        (setf l_abPath (AbPath.jnew_2 (jm_toString_0 l_stringBuffer) (ShippingMethodsFactory.jstatic_SHIPPINGMETHODSFILENAME)))
        (setf l_data (jm_get_1 (CryptFileReader.jnew_2 (slot-value (TransformInfoObjectConfigData.jm_getInstance_0) 'f_UNCRYPTED_EXTENSION) (slot-value (TransformInfoObjectConfigData.jm_getInstance_0) 'f_ENCRYPTED_EXTENSION)) l_abPath))
        (setf (JR.lexicalField this 'f_document) (DomDocumentHelper.jm_create_1 l_data))
        (setf (JR.lexicalField this 'f_shippingVector) (BasicArrayListD.jnew_0))
        (setf l_nodeList (jm_getElementsByTagName_1 (JR.lexicalField this 'f_document) (ShippingMethodsData.jstatic_NAME)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (jm_getLength_0 l_nodeList))
                (cl-block jcontinue
            (setf l_node (jm_item_1 l_nodeList l_index))
            (setf l_shippingMethodNodeChildren (jm_getChildNodes_0 l_node))
            (setf l_shippingMethodNameNode (DomSearchHelper.jm_getNode_2 (ShippingMethodData.jstatic_NAME) l_shippingMethodNodeChildren))
            (setf l_classNameNode (DomSearchHelper.jm_getNode_2 (DynamicObjectData.jstatic_NAME) (jm_getChildNodes_0 l_shippingMethodNameNode)))
            (setf l_shippingMethodClassName (DomNodeHelper.jm_getTextNodeValue_1 l_classNameNode))
            (setf l_shippingMethodInterface (jm_getInstance_2 (AbeFactory.jm_getInstance_0) l_abeClientInformation l_shippingMethodClassName))
            (jm_add_1 (JR.lexicalField this 'f_shippingVector) l_shippingMethodInterface)
            (setf l_defaultShippingMethodNameNode (DomSearchHelper.jm_getNode_2 (ShippingMethodData.jstatic_DEFAULT) (jm_getChildNodes_0 l_shippingMethodNameNode)))
            (setf l_defaultShippingMethodNameNodeValue (DomNodeHelper.jm_getTextNodeValue_1 l_defaultShippingMethodNameNode))
            (if (and (not (null l_defaultShippingMethodNameNodeValue)) (= (JR.compareTo l_defaultShippingMethodNameNodeValue (ShippingMethodData.jstatic_DEFAULT)) 0))
                (progn
                (setf (JR.lexicalField this 'f_defaultShippingMethodInterface) l_shippingMethodInterface))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (if (< (jm_size_0 (JR.lexicalField this 'f_shippingVector)) 1)
            (progn
            (setf (JR.lexicalField this 'f_defaultShippingMethodInterface) (BasicWeightShippingModuleView.jnew_0))
            (jm_add_1 (JR.lexicalField this 'f_shippingVector) (JR.lexicalField this 'f_defaultShippingMethodInterface))
            (jm_add_1 (JR.lexicalField this 'f_shippingVector) (NoShippingModuleView.jnew_0))))))
  this)

    
(unless (fboundp 'jm_getInstance_0) (cl-defgeneric jm_getInstance_0 (this)))
(cl-defmethod jm_getInstance_0 ((this ShippingMethodsFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_shippingVector)))))

    
(unless (fboundp 'jm_getDefaultInstance_0) (cl-defgeneric jm_getDefaultInstance_0 (this)))
(cl-defmethod jm_getDefaultInstance_0 ((this ShippingMethodsFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_defaultShippingMethodInterface)))))


(JR.classPackage "ShippingMethodsFactory" "org.allbinary.business.user.commerce.shipping")

