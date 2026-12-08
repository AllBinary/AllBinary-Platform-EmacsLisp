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
;;;; package views.admin.storefront

(defclass StoreFrontComponent (HttpStoreComponentView)
  ((f_logUtil :initform nil)
   (f_newStoreFrontInterface :initform nil)))

    
(defun StoreFrontComponent.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'StoreFrontComponent)))
    (StoreFrontComponent.jinit_1 this l_transformInfoInterface)
    this))

(defun StoreFrontComponent.jinit_1 (this l_transformInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "HttpStoreComponentView" 1 this l_transformInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
     nil)
        (setf (JR.lexicalField this 'f_newStoreFrontInterface) (StoreFront.jnew_1 (jm_getRequest_0 (jm_getPageContext_0 this))))
        (if (null (jm_getName_0 (JR.lexicalField this 'f_newStoreFrontInterface)))
            (progn
            (jm_setName_1 (JR.lexicalField this 'f_newStoreFrontInterface) (jm_getStoreName_0 (jm_getWeblisketSession_0 this)))))))
  this)

    
(unless (fboundp 'jm_view_0) (cl-defgeneric jm_view_0 (this)))
(cl-defmethod jm_view_0 ((this StoreFrontComponent))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (cl-return-from jreturn (JR.superCall (quote HttpStoreComponentView) (function jm_view_0) this))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "view" l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "StoreFrontComponent" "HttpStoreComponentView")


(JR.classPackage "StoreFrontComponent" "views.admin.storefront")

