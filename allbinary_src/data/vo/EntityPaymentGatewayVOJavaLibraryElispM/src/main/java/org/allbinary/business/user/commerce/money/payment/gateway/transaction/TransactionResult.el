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
;;;; package org.allbinary.business.user.commerce.money.payment.gateway.transaction

(defclass TransactionResult (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_keyValuePairs :initform nil)
   (f_result :initform nil)))

(JR.registerInterfaces (quote TransactionResult) (quote (TransactionResultInterface )))

    
(defun TransactionResult.jnew_1 (l_result)
  (let ((this (make-instance 'TransactionResult)))
    (TransactionResult.jinit_1 this l_result)
    this))

(defun TransactionResult.jinit_1 (this l_result)
  (JR.overload (list
    (list (function TransactionResult.jinit_1__1) (list "?" "S"))
    (list (function TransactionResult.jinit_1__2) (list "?" "L:HashMap"))) this l_result))

(defun TransactionResult.jinit_1__1 (this l_result)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
  (let (l_tokenizer l_tokens l_tokenizer2 l_hashtable l_exceptionMessage)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf (JR.lexicalField this 'f_result) l_result)
            (setf l_tokenizer (Tokenizer.jnew_1 (slot-value (CommonSeps.jm_getInstance_0) 'f_AMPERSAND)))
            (setf l_tokens (jm_getTokensFromString_2 l_tokenizer l_result (BasicArrayListD.jnew_0)))
            (setf l_tokenizer2 (Tokenizer.jnew_1 (slot-value (CommonSeps.jm_getInstance_0) 'f_EQUALS)))
            (setf l_hashtable (jm_getTokens_1 l_tokenizer2 l_tokens))
            (jm_putAll_1 (JR.lexicalField this 'f_keyValuePairs) l_hashtable)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_exceptionMessage "TransactionResult Constructor Failed")
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_exceptionMessage this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR)))) (t (signal (car jcaught) (cdr jcaught))))))))
  this)

    
(defun TransactionResult.jinit_1__2 (this l_keyValuePairs)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
  (let ()
    (cl-block jreturn
        (setf l_keyValuePairs l_keyValuePairs)
        (setf (JR.lexicalField this 'f_result) "Needs to have the hashmap converted to string for other constructor")))
  this)

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this TransactionResult))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_result)))))

    
(unless (fboundp 'jm_toHashMap_0) (cl-defgeneric jm_toHashMap_0 (this)))
(cl-defmethod jm_toHashMap_0 ((this TransactionResult))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_keyValuePairs)))))

    
(unless (fboundp 'jm_getAllPossibleKeys_0) (cl-defgeneric jm_getAllPossibleKeys_0 (this)))
(cl-defmethod jm_getAllPossibleKeys_0 ((this TransactionResult))
  (let (l_paymentTransactionKeysFactory l_verisignResponseKeys)
    (cl-block jreturn
        (setf l_paymentTransactionKeysFactory (PaymentTransactionKeysFactory.jm_getInstance_0))
        (setf l_verisignResponseKeys (BasicArrayListD.jnew_0))
        (jm_add_1 l_verisignResponseKeys (JR.toString (slot-value l_paymentTransactionKeysFactory 'f_RESULT)))
        (jm_add_1 l_verisignResponseKeys (JR.toString (slot-value l_paymentTransactionKeysFactory 'f_PNREF)))
        (jm_add_1 l_verisignResponseKeys (JR.toString (slot-value l_paymentTransactionKeysFactory 'f_RESPMSG)))
        (jm_add_1 l_verisignResponseKeys (JR.toString (slot-value l_paymentTransactionKeysFactory 'f_AUTHCODE)))
        (jm_add_1 l_verisignResponseKeys (JR.toString (slot-value l_paymentTransactionKeysFactory 'f_AVSADDR)))
        (jm_add_1 l_verisignResponseKeys (JR.toString (slot-value l_paymentTransactionKeysFactory 'f_AVSZIP)))
        (jm_add_1 l_verisignResponseKeys (JR.toString (slot-value l_paymentTransactionKeysFactory 'f_ORIGRESULT)))
        (jm_add_1 l_verisignResponseKeys (JR.toString (slot-value l_paymentTransactionKeysFactory 'f_STATUS)))
        (jm_add_1 l_verisignResponseKeys (JR.toString (slot-value l_paymentTransactionKeysFactory 'f_FRAUDCODE)))
        (jm_add_1 l_verisignResponseKeys (JR.toString (slot-value l_paymentTransactionKeysFactory 'f_FRAUDMSG)))
        (jm_add_1 l_verisignResponseKeys (JR.toString (slot-value l_paymentTransactionKeysFactory 'f_ERRCODE)))
        (jm_add_1 l_verisignResponseKeys (JR.toString (slot-value l_paymentTransactionKeysFactory 'f_SCORE)))
        (jm_add_1 l_verisignResponseKeys (JR.toString (slot-value l_paymentTransactionKeysFactory 'f_REASON1)))
        (jm_add_1 l_verisignResponseKeys (JR.toString (slot-value l_paymentTransactionKeysFactory 'f_REASON2)))
        (jm_add_1 l_verisignResponseKeys (JR.toString (slot-value l_paymentTransactionKeysFactory 'f_REASON3)))
        (jm_add_1 l_verisignResponseKeys (JR.toString (slot-value l_paymentTransactionKeysFactory 'f_EXCEPTION1)))
        (jm_add_1 l_verisignResponseKeys (JR.toString (slot-value l_paymentTransactionKeysFactory 'f_EXCEPTION2)))
        (jm_add_1 l_verisignResponseKeys (JR.toString (slot-value l_paymentTransactionKeysFactory 'f_EXCEPTION3)))
        (jm_add_1 l_verisignResponseKeys (JR.toString (slot-value l_paymentTransactionKeysFactory 'f_EXCEPTION4)))
        (jm_add_1 l_verisignResponseKeys (JR.toString (slot-value l_paymentTransactionKeysFactory 'f_EXCEPTION5)))
        (jm_add_1 l_verisignResponseKeys (JR.toString (slot-value l_paymentTransactionKeysFactory 'f_EXCEPTION6)))
        (jm_add_1 l_verisignResponseKeys (JR.toString (slot-value l_paymentTransactionKeysFactory 'f_EXCEPTION7)))
        (cl-return-from jreturn l_verisignResponseKeys))))

    
(unless (fboundp 'jm_getValues_0) (cl-defgeneric jm_getValues_0 (this)))
(cl-defmethod jm_getValues_0 ((this TransactionResult))
  (let (l_keyVector l_valueVector l_size l_key l_stringUtil l_i)
    (cl-block jreturn
        (setf l_keyVector (jm_getAllPossibleKeys_0 this))
        (setf l_valueVector (BasicArrayListD.jnew_0))
        (setf l_size (jm_size_0 l_keyVector))
        (progn
            (setf l_i 0)
            (cl-block jbreak (while (< l_i l_size)
                (cl-block jcontinue
            (setf l_key (jm_get_1 l_keyVector l_i))
            (if (jm_containsKey_1 (JR.lexicalField this 'f_keyValuePairs) l_key)
                (progn
                (jm_add_1 l_valueVector (jm_get_1 (JR.lexicalField this 'f_keyValuePairs) l_key)))
                (progn
                (setf l_stringUtil (StringUtil.jm_getInstance_0))
                (jm_add_1 l_valueVector (slot-value l_stringUtil 'f_EMPTY_STRING)))))
                (setf l_i (JR.i32 (+ l_i 1))))))
        (cl-return-from jreturn l_valueVector))))

    
(unless (fboundp 'jm_getPnRef_0) (cl-defgeneric jm_getPnRef_0 (this)))
(cl-defmethod jm_getPnRef_0 ((this TransactionResult))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_keyValuePairs) (JR.toString (slot-value (PaymentTransactionKeysFactory.jm_getInstance_0) 'f_PNREF)))))))

    
(unless (fboundp 'jm_getRespMsg_0) (cl-defgeneric jm_getRespMsg_0 (this)))
(cl-defmethod jm_getRespMsg_0 ((this TransactionResult))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_keyValuePairs) (JR.toString (slot-value (PaymentTransactionKeysFactory.jm_getInstance_0) 'f_RESPMSG)))))))

    
(unless (fboundp 'jm_getResult_0) (cl-defgeneric jm_getResult_0 (this)))
(cl-defmethod jm_getResult_0 ((this TransactionResult))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_keyValuePairs) (JR.toString (slot-value (PaymentTransactionKeysFactory.jm_getInstance_0) 'f_RESULT)))))))

    
(unless (fboundp 'jm_getScore_0) (cl-defgeneric jm_getScore_0 (this)))
(cl-defmethod jm_getScore_0 ((this TransactionResult))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_keyValuePairs) (JR.toString (slot-value (PaymentTransactionKeysFactory.jm_getInstance_0) 'f_SCORE)))))))

    
(unless (fboundp 'jm_getStatus_0) (cl-defgeneric jm_getStatus_0 (this)))
(cl-defmethod jm_getStatus_0 ((this TransactionResult))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_keyValuePairs) (JR.toString (slot-value (PaymentTransactionKeysFactory.jm_getInstance_0) 'f_STATUS)))))))

    
(unless (fboundp 'jm_getFraudCode_0) (cl-defgeneric jm_getFraudCode_0 (this)))
(cl-defmethod jm_getFraudCode_0 ((this TransactionResult))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_keyValuePairs) (JR.toString (slot-value (PaymentTransactionKeysFactory.jm_getInstance_0) 'f_FRAUDCODE)))))))

    
(unless (fboundp 'jm_getFraudMsg_0) (cl-defgeneric jm_getFraudMsg_0 (this)))
(cl-defmethod jm_getFraudMsg_0 ((this TransactionResult))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_keyValuePairs) (JR.toString (slot-value (PaymentTransactionKeysFactory.jm_getInstance_0) 'f_FRAUDMSG)))))))

    
(unless (fboundp 'jm_getOrigResult_0) (cl-defgeneric jm_getOrigResult_0 (this)))
(cl-defmethod jm_getOrigResult_0 ((this TransactionResult))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_keyValuePairs) (JR.toString (slot-value (PaymentTransactionKeysFactory.jm_getInstance_0) 'f_ORIGRESULT)))))))

    
(unless (fboundp 'jm_getAvsAddr_0) (cl-defgeneric jm_getAvsAddr_0 (this)))
(cl-defmethod jm_getAvsAddr_0 ((this TransactionResult))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_keyValuePairs) (JR.toString (slot-value (PaymentTransactionKeysFactory.jm_getInstance_0) 'f_AVSADDR)))))))

    
(unless (fboundp 'jm_getAvsZip_0) (cl-defgeneric jm_getAvsZip_0 (this)))
(cl-defmethod jm_getAvsZip_0 ((this TransactionResult))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_keyValuePairs) (JR.toString (slot-value (PaymentTransactionKeysFactory.jm_getInstance_0) 'f_AVSZIP)))))))

    
(unless (fboundp 'jm_getErrCode_0) (cl-defgeneric jm_getErrCode_0 (this)))
(cl-defmethod jm_getErrCode_0 ((this TransactionResult))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_keyValuePairs) (JR.toString (slot-value (PaymentTransactionKeysFactory.jm_getInstance_0) 'f_ERRCODE)))))))

    
(unless (fboundp 'jm_getException1_0) (cl-defgeneric jm_getException1_0 (this)))
(cl-defmethod jm_getException1_0 ((this TransactionResult))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_keyValuePairs) (JR.toString (slot-value (PaymentTransactionKeysFactory.jm_getInstance_0) 'f_EXCEPTION1)))))))

    
(unless (fboundp 'jm_getException2_0) (cl-defgeneric jm_getException2_0 (this)))
(cl-defmethod jm_getException2_0 ((this TransactionResult))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_keyValuePairs) (JR.toString (slot-value (PaymentTransactionKeysFactory.jm_getInstance_0) 'f_EXCEPTION2)))))))

    
(unless (fboundp 'jm_getException3_0) (cl-defgeneric jm_getException3_0 (this)))
(cl-defmethod jm_getException3_0 ((this TransactionResult))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_keyValuePairs) (JR.toString (slot-value (PaymentTransactionKeysFactory.jm_getInstance_0) 'f_EXCEPTION3)))))))

    
(unless (fboundp 'jm_getException4_0) (cl-defgeneric jm_getException4_0 (this)))
(cl-defmethod jm_getException4_0 ((this TransactionResult))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_keyValuePairs) (JR.toString (slot-value (PaymentTransactionKeysFactory.jm_getInstance_0) 'f_EXCEPTION4)))))))

    
(unless (fboundp 'jm_getException5_0) (cl-defgeneric jm_getException5_0 (this)))
(cl-defmethod jm_getException5_0 ((this TransactionResult))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_keyValuePairs) (JR.toString (slot-value (PaymentTransactionKeysFactory.jm_getInstance_0) 'f_EXCEPTION5)))))))

    
(unless (fboundp 'jm_getException6_0) (cl-defgeneric jm_getException6_0 (this)))
(cl-defmethod jm_getException6_0 ((this TransactionResult))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_keyValuePairs) (JR.toString (slot-value (PaymentTransactionKeysFactory.jm_getInstance_0) 'f_EXCEPTION6)))))))

    
(unless (fboundp 'jm_getException7_0) (cl-defgeneric jm_getException7_0 (this)))
(cl-defmethod jm_getException7_0 ((this TransactionResult))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_keyValuePairs) (JR.toString (slot-value (PaymentTransactionKeysFactory.jm_getInstance_0) 'f_EXCEPTION7)))))))

    
(unless (fboundp 'jm_getReason1_0) (cl-defgeneric jm_getReason1_0 (this)))
(cl-defmethod jm_getReason1_0 ((this TransactionResult))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_keyValuePairs) (JR.toString (slot-value (PaymentTransactionKeysFactory.jm_getInstance_0) 'f_REASON1)))))))

    
(unless (fboundp 'jm_getReason2_0) (cl-defgeneric jm_getReason2_0 (this)))
(cl-defmethod jm_getReason2_0 ((this TransactionResult))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_keyValuePairs) (JR.toString (slot-value (PaymentTransactionKeysFactory.jm_getInstance_0) 'f_REASON2)))))))

    
(unless (fboundp 'jm_getReason3_0) (cl-defgeneric jm_getReason3_0 (this)))
(cl-defmethod jm_getReason3_0 ((this TransactionResult))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_keyValuePairs) (JR.toString (slot-value (PaymentTransactionKeysFactory.jm_getInstance_0) 'f_REASON3)))))))
(JR.inheritStatics "TransactionResult" "TransactionResultInterface")


(JR.classPackage "TransactionResult" "org.allbinary.business.user.commerce.money.payment.gateway.transaction")

