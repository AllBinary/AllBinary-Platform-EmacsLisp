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
;;;; package admin.tags

(defclass BasketTag (CustomTagSupport)
  ((f_logUtil :initform nil)
   (f_command :initform nil)
   (f_storeName :initform nil)
   (f_propertiesHashMap :initform nil)))

    
(defun BasketTag.jnew_0 ()
  (let ((this (make-instance 'BasketTag)))
    (BasketTag.jinit_0 this)
    this))

(defun BasketTag.jinit_0 (this)
  (JR.superInit "CustomTagSupport" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_setCommand_1) (cl-defgeneric jm_setCommand_1 (this p1)))
(cl-defmethod jm_setCommand_1 ((this BasketTag) l_command)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_command) l_command))))

    
(unless (fboundp 'jm_setStoreName_1) (cl-defgeneric jm_setStoreName_1 (this p1)))
(cl-defmethod jm_setStoreName_1 ((this BasketTag) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_storeName) l_value))))

    
(unless (fboundp 'jm_isBasketEmpty_0) (cl-defgeneric jm_isBasketEmpty_0 (this)))
(cl-defmethod jm_isBasketEmpty_0 ((this BasketTag))
  (let (l_anyType l_method l_emptyBoolean)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_anyType (jm_getInstance_2 (BasketHelperFactory.jnew_0) (JR.lexicalField this 'f_propertiesHashMap) (JR.lexicalField this 'f_pageContext)))
            (setf l_method (jm_getMethod_2 (JR.className l_anyType) "isBasketEmpty" nil))
            (setf l_emptyBoolean (jm_invoke_2 l_method l_anyType nil))
            (cl-return-from jreturn (jm_booleanValue_0 l_emptyBoolean))) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e)))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "isBasketEmpty()" l_e)))
            (cl-return-from jreturn t))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_addItemToBasket_0) (cl-defgeneric jm_addItemToBasket_0 (this)))
(cl-defmethod jm_addItemToBasket_0 ((this BasketTag))
  (let (l_anyType l_method l_emptyBoolean l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_anyType (jm_getInstance_2 (BasketRequestHelperFactory.jnew_0) (JR.lexicalField this 'f_propertiesHashMap) (JR.lexicalField this 'f_pageContext)))
            (setf l_method (jm_getMethod_2 (JR.className l_anyType) "addItemToBasket" nil))
            (setf l_emptyBoolean (jm_invoke_2 l_method l_anyType nil))
            (cl-return-from jreturn (jm_booleanValue_0 l_emptyBoolean))) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e)))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to add item from Basket")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "addItemToBasket()" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_removeItemFromBasket_0) (cl-defgeneric jm_removeItemFromBasket_0 (this)))
(cl-defmethod jm_removeItemFromBasket_0 ((this BasketTag))
  (let (l_anyType l_method l_emptyBoolean l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_anyType (jm_getInstance_2 (BasketRequestHelperFactory.jnew_0) (JR.lexicalField this 'f_propertiesHashMap) (JR.lexicalField this 'f_pageContext)))
            (setf l_method (jm_getMethod_2 (JR.className l_anyType) "removeItemFromBasket" nil))
            (setf l_emptyBoolean (jm_invoke_2 l_method l_anyType nil))
            (cl-return-from jreturn (jm_booleanValue_0 l_emptyBoolean))) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e)))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to remove item from Basket")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "removeItemFromBasket()" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_adjustBasket_0) (cl-defgeneric jm_adjustBasket_0 (this)))
(cl-defmethod jm_adjustBasket_0 ((this BasketTag))
  (let (l_anyType l_method l_emptyBoolean l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_anyType (jm_getInstance_2 (BasketRequestHelperFactory.jnew_0) (JR.lexicalField this 'f_propertiesHashMap) (JR.lexicalField this 'f_pageContext)))
            (setf l_method (jm_getMethod_2 (JR.className l_anyType) "adjustBasket" nil))
            (setf l_emptyBoolean (jm_invoke_2 l_method l_anyType nil))
            (cl-return-from jreturn (jm_booleanValue_0 l_emptyBoolean))) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e)))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to Adjust Basket")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "adjustBasket()" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_doStartTag_0) (cl-defgeneric jm_doStartTag_0 (this)))
(cl-defmethod jm_doStartTag_0 ((this BasketTag))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (not (null (JR.lexicalField this 'f_command)))
                (progn
                (setf (JR.lexicalField this 'f_propertiesHashMap) (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
                (jm_put_2 (JR.lexicalField this 'f_propertiesHashMap) (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME) (JR.lexicalField this 'f_storeName))
                (if (= (JR.compareTo (JR.lexicalField this 'f_command) (BasketData.jstatic_INSERT)) 0)
                    (progn
                    (if (not (jm_addItemToBasket_0 this))
                        (progn
                        (jm_println_1 (jm_getOut_0 (JR.lexicalField this 'f_pageContext)) "Item is not currently being sold.<p/>"))))
                    (if (= (JR.compareTo (JR.lexicalField this 'f_command) (BasketData.jstatic_DELETE)) 0)
                    (progn
                    (jm_removeItemFromBasket_0 this))
                    (if (= (JR.compareTo (JR.lexicalField this 'f_command) (BasketData.jstatic_ADJUST)) 0)
                    (progn
                    (jm_adjustBasket_0 this))
                    (if (= (JR.compareTo (JR.lexicalField this 'f_command) (BasketData.jstatic_ISEMPTY)) 0)
                    (progn
                    (if (jm_isBasketEmpty_0 this)
                        (progn
                        (cl-return-from jreturn (JR.lexicalField this 'f_EVAL_BODY_INCLUDE)))
                        (progn
                        (cl-return-from jreturn (CustomTagSupport.jstatic_SKIP_BODY)))))))))))
            (cl-return-from jreturn (CustomTagSupport.jstatic_SKIP_BODY))) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (AbResponseHandler.jm_sendJspTagLicensingRedirect_2 (JR.lexicalField this 'f_pageContext) l_e)
            (cl-return-from jreturn (CustomTagSupport.jstatic_SKIP_BODY))))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (AbResponseHandler.jm_sendJspTagRedirect_2 (JR.lexicalField this 'f_pageContext) l_e)
            (cl-return-from jreturn (CustomTagSupport.jstatic_SKIP_BODY)))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "BasketTag" "CustomTagSupport")


(JR.classPackage "BasketTag" "admin.tags")

