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
;;;; package admin.taghelpers

(defclass BasketHelper (TagHelper)
  ((f_logUtil :initform nil)
   (f_weblisketSession :initform nil)
   (f_storeFrontInterface :initform nil)
   (f_propertiesHashMap :initform nil)
   (f_pageContext :initform nil)
   (f_MAX :initform 0)))

    
(defun BasketHelper.jnew_2 (l_hashMap l_pageContext)
  (let ((this (make-instance 'BasketHelper)))
    (BasketHelper.jinit_2 this l_hashMap l_pageContext)
    this))

(defun BasketHelper.jinit_2 (this l_hashMap l_pageContext)
  (JR.superInit "TagHelper" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
    
    (setf (slot-value this 'f_MAX) 200)
  (let (l_storeName)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_propertiesHashMap) l_hashMap)
        (setf (JR.lexicalField this 'f_pageContext) l_pageContext)
        (setf l_storeName (jm_get_1 (JR.lexicalField this 'f_propertiesHashMap) (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME)))
        (if (not (null l_storeName))
            (progn
            (setf (JR.lexicalField this 'f_storeFrontInterface) (StoreFrontFactory.jm_getInstance_1 l_storeName))))
        (setf (JR.lexicalField this 'f_weblisketSession) (WeblisketSession.jnew_2 l_hashMap l_pageContext))))
  this)

    
(unless (fboundp 'jm_isBasketEmpty_0) (cl-defgeneric jm_isBasketEmpty_0 (this)))
(cl-defmethod jm_isBasketEmpty_0 ((this BasketHelper))
  (let (l_basket)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_basket (jm_getBasket_0 (jm_getOrder_0 (JR.lexicalField this 'f_weblisketSession))))
            (if (<= (jm_intValue_0 (jm_getNumberOfItems_0 l_basket)) 0)
                (progn
                (cl-return-from jreturn t))
                (progn
                (cl-return-from jreturn nil)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "isBasketEmpty()" l_e)))
            (cl-return-from jreturn t))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "BasketHelper" "TagHelper")


(JR.classPackage "BasketHelper" "admin.taghelpers")

