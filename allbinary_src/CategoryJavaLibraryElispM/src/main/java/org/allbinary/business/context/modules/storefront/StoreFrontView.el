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
;;;; package org.allbinary.business.context.modules.storefront

(defclass StoreFrontView (JObject)
  ((f_logUtil :initform nil)
   (f_storeFrontInterface :initform nil)))

(JR.registerInterfaces (quote StoreFrontView) (quote (DomNodeInterface )))

    
(defun StoreFrontView.jnew_1 (l_storeFrontInterface)
  (let ((this (make-instance 'StoreFrontView)))
    (StoreFrontView.jinit_1 this l_storeFrontInterface)
    this))

(defun StoreFrontView.jinit_1 (this l_storeFrontInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
  (let (l_commonStrings)
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Constructing: StoreFrontView for: " (jm_getName_0 l_storeFrontInterface)) this (slot-value l_commonStrings 'f_GET_INSTANCE))))
        (setf (JR.lexicalField this 'f_storeFrontInterface) l_storeFrontInterface)))
  this)

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this StoreFrontView) l_document)
  (let (l_hashMap l_storeFrontData l_node)
    (cl-block jreturn
        (setf l_hashMap (jm_toHashMap_0 (JR.lexicalField this 'f_storeFrontInterface)))
        (setf l_storeFrontData (StoreFrontData.jm_getInstance_0))
        (jm_put_2 l_hashMap (slot-value l_storeFrontData 'f_CURRENTHOMEHOSTNAME) (jm_getCurrentHomeHostName_0 (JR.lexicalField this 'f_storeFrontInterface)))
        (jm_put_2 l_hashMap (slot-value l_storeFrontData 'f_CURRENTHOMEHOSTNAMEPATH) (jm_getCurrentHomeHostNamePath_0 (JR.lexicalField this 'f_storeFrontInterface)))
        (jm_put_2 l_hashMap (slot-value l_storeFrontData 'f_CURRENTHOSTNAME) (jm_getCurrentHostName_0 (JR.lexicalField this 'f_storeFrontInterface)))
        (jm_put_2 l_hashMap (slot-value l_storeFrontData 'f_CURRENTHOSTNAMEPATH) (jm_getCurrentHostNamePath_0 (JR.lexicalField this 'f_storeFrontInterface)))
        (jm_put_2 l_hashMap (BasketData.jstatic_NAME) (jm_getBasketName_0 (JR.lexicalField this 'f_storeFrontInterface)))
        (setf l_node (ModDomHelper.jm_createNameValueNodes_3 l_document (slot-value l_storeFrontData 'f_NAME) l_hashMap))
        (cl-return-from jreturn l_node))))
(JR.inheritStatics "StoreFrontView" "DomNodeInterface")


(JR.classPackage "StoreFrontView" "org.allbinary.business.context.modules.storefront")

