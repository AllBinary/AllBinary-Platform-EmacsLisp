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
;;;; package tags.generic.address.shipping

(defclass ShippingAddressTag (StoreValidationTransformTag)
  ((f_value :initform nil)))

    
(defun ShippingAddressTag.jnew_0 ()
  (let ((this (make-instance 'ShippingAddressTag)))
    (ShippingAddressTag.jinit_0 this)
    this))

(defun ShippingAddressTag.jinit_0 (this)
  (JR.superInit "StoreValidationTransformTag" 0 this)
    
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_doStartTag_0) (cl-defgeneric jm_doStartTag_0 (this)))
(cl-defmethod jm_doStartTag_0 ((this ShippingAddressTag))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (not (null (jm_getCommand_0 this)))
                (progn
                (if (= (jm_compareTo_1 (jm_getCommand_0 this) (GLOBALS2.jstatic_VIEW)) 0)
                    (progn
                    (jm_setName_1 this "Basic Shipping Address View")
                    (jm_setObjectFile_1 this "views.generic.address.shipping.ViewShippingAddressesView"))
                    (if (= (jm_compareTo_1 (jm_getCommand_0 this) (GLOBALS2.jstatic_EDIT)) 0)
                    (progn
                    (jm_setName_1 this "Basic Shipping Address View")
                    (jm_setObjectFile_1 this "views.generic.address.shipping.EditShippingAddressesView"))
                    (if (= (jm_compareTo_1 (jm_getCommand_0 this) (GLOBALS2.jstatic_NEW)) 0)
                    (progn
                    (jm_setName_1 this "Basic Shipping Address View")
                    (jm_setObjectFile_1 this "views.generic.address.shipping.NewShippingAddressesView"))
                    (if (= (jm_compareTo_1 (jm_getCommand_0 this) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INSERT)) 0)
                    (progn
                    (jm_setName_1 this "Basic Shipping Address View")
                    (jm_setObjectFile_1 this "views.generic.address.shipping.AddShippingAddressesView"))
                    (if (= (jm_compareTo_1 (jm_getCommand_0 this) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_DELETE)) 0)
                    (progn
                    (jm_setName_1 this "Basic Shipping Address View")
                    (jm_setObjectFile_1 this "views.generic.address.shipping.DeleteShippingAddressesView"))
                    (if (= (jm_compareTo_1 (jm_getCommand_0 this) (ShippingAddressData.jstatic_SELECT)) 0)
                    (progn
                    (jm_setName_1 this "Basic Shipping Address View")
                    (jm_setObjectFile_1 this "views.generic.address.shipping.SelectShippingAddressesView"))
                    (if (= (jm_compareTo_1 (jm_getCommand_0 this) (ShippingAddressData.jstatic_SETTOBILLINGADDRESS)) 0)
                    (progn
                    (jm_setName_1 this "Basic Shipping Address View")
                    (jm_setObjectFile_1 this "views.generic.address.shipping.SetShippingAddressesView"))
                    (progn
                    (JR.throw (JR.newException "Exception" (JR.concat "No Such View Command: " (JR.str (jm_getCommand_0 this)))))))))))))
                (cl-return-from jreturn (JR.superCall (quote StoreValidationTransformTag) (function jm_doStartTag_0) this))))
            (JR.throw (JR.newException "Exception" "Command Null"))) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (AbResponseHandler.jm_sendJspTagLicensingRedirect_2 (JR.lexicalField this 'f_pageContext) l_e)
            (cl-return-from jreturn (StoreValidationTransformTag.jstatic_SKIP_BODY))))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (AbResponseHandler.jm_sendJspTagRedirect_2 (JR.lexicalField this 'f_pageContext) l_e)
            (cl-return-from jreturn (StoreValidationTransformTag.jstatic_SKIP_BODY)))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "ShippingAddressTag" "StoreValidationTransformTag")


(JR.classPackage "ShippingAddressTag" "tags.generic.address.shipping")

