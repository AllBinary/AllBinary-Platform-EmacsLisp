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

(defclass StoreFrontViewFactory (JObject)
  ((f_logUtil :initform nil)))

    
(defun StoreFrontViewFactory.jnew_0 ()
  (let ((this (make-instance 'StoreFrontViewFactory)))
    (StoreFrontViewFactory.jinit_0 this)
    this))

(defun StoreFrontViewFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun StoreFrontViewFactory.jm_getInstance_1 (l_storeName)
  (let (l_logUtil l_storeFronts l_commonStrings)
    (cl-block jreturn
        (setf l_logUtil (LogUtil.jm_getInstance_0))
        (condition-case jcaught (progn
            (setf l_storeFronts (jm_getStoreFrontsEntityInstance_0 (StoreFrontsEntityFactory.jm_getInstance_0)))
            (cl-return-from jreturn (StoreFrontView.jnew_1 (jm_getStoreFrontInterface_1 l_storeFronts l_storeName)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_FACTORYERROR))
                (progn
                (jm_put_4 l_logUtil (slot-value l_commonStrings 'f_EXCEPTION) "StoreFrontFactory" (slot-value l_commonStrings 'f_GET_INSTANCE) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "StoreFrontViewFactory" "org.allbinary.business.context.modules.storefront")

