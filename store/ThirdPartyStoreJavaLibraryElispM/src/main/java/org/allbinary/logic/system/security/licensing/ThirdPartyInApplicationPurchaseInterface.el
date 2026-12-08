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
;;;; package org.allbinary.logic.system.security.licensing

(defclass ThirdPartyInApplicationPurchaseInterface (JObject)
  ())

(defun ThirdPartyInApplicationPurchaseInterface.jnew_0 ()
  (let ((this (make-instance 'ThirdPartyInApplicationPurchaseInterface)))
    (ThirdPartyInApplicationPurchaseInterface.jinit_0 this)
    this))

(defun ThirdPartyInApplicationPurchaseInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_isPurchased_1) (cl-defgeneric jm_isPurchased_1 (this p1)))
(cl-defmethod jm_isPurchased_1 ((this ThirdPartyInApplicationPurchaseInterface) l_lockableFeature)
  (JR.throw (JR.newException "AbstractMethodError" "isPurchased")))

    
(unless (fboundp 'jm_onCreate_2) (cl-defgeneric jm_onCreate_2 (this p1 p2)))
(cl-defmethod jm_onCreate_2 ((this ThirdPartyInApplicationPurchaseInterface) l_anyType l_stateObject)
  (JR.throw (JR.newException "AbstractMethodError" "onCreate")))

    
(unless (fboundp 'jm_onDestroy_0) (cl-defgeneric jm_onDestroy_0 (this)))
(cl-defmethod jm_onDestroy_0 ((this ThirdPartyInApplicationPurchaseInterface))
  (JR.throw (JR.newException "AbstractMethodError" "onDestroy")))

    
(unless (fboundp 'jm_onStart_0) (cl-defgeneric jm_onStart_0 (this)))
(cl-defmethod jm_onStart_0 ((this ThirdPartyInApplicationPurchaseInterface))
  (JR.throw (JR.newException "AbstractMethodError" "onStart")))

    
(unless (fboundp 'jm_onActivityResult_3) (cl-defgeneric jm_onActivityResult_3 (this p1 p2 p3)))
(cl-defmethod jm_onActivityResult_3 ((this ThirdPartyInApplicationPurchaseInterface) l_requestCode l_resultCode l_dataObject)
  (JR.throw (JR.newException "AbstractMethodError" "onActivityResult")))

    
(unless (fboundp 'jm_onSaveInstanceState_1) (cl-defgeneric jm_onSaveInstanceState_1 (this p1)))
(cl-defmethod jm_onSaveInstanceState_1 ((this ThirdPartyInApplicationPurchaseInterface) l_anyType)
  (JR.throw (JR.newException "AbstractMethodError" "onSaveInstanceState")))

    
(unless (fboundp 'jm_onStop_0) (cl-defgeneric jm_onStop_0 (this)))
(cl-defmethod jm_onStop_0 ((this ThirdPartyInApplicationPurchaseInterface))
  (JR.throw (JR.newException "AbstractMethodError" "onStop")))

    
(unless (fboundp 'jm_requestPurchase_1) (cl-defgeneric jm_requestPurchase_1 (this p1)))
(cl-defmethod jm_requestPurchase_1 ((this ThirdPartyInApplicationPurchaseInterface) l_lockableFeature)
  (JR.throw (JR.newException "AbstractMethodError" "requestPurchase")))

    
(unless (fboundp 'jm_requestReceipts_0) (cl-defgeneric jm_requestReceipts_0 (this)))
(cl-defmethod jm_requestReceipts_0 ((this ThirdPartyInApplicationPurchaseInterface))
  (JR.throw (JR.newException "AbstractMethodError" "requestReceipts")))

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this ThirdPartyInApplicationPurchaseInterface) l_lockableFeature)
  (JR.throw (JR.newException "AbstractMethodError" "add")))

    
(unless (fboundp 'jm_getUserName_0) (cl-defgeneric jm_getUserName_0 (this)))
(cl-defmethod jm_getUserName_0 ((this ThirdPartyInApplicationPurchaseInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getUserName")))

    
(unless (fboundp 'jm_isEnabled_0) (cl-defgeneric jm_isEnabled_0 (this)))
(cl-defmethod jm_isEnabled_0 ((this ThirdPartyInApplicationPurchaseInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isEnabled")))


(JR.classPackage "ThirdPartyInApplicationPurchaseInterface" "org.allbinary.logic.system.security.licensing")

