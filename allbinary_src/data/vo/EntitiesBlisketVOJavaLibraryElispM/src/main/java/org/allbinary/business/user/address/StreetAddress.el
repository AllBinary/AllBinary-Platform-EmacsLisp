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
;;;; package org.allbinary.business.user.address

(defclass StreetAddress (JObject)
  ((f_logUtil :initform nil)
   (f_id :initform nil)
   (f_name :initform nil)
   (f_street :initform nil)
   (f_city :initform nil)
   (f_state :initform nil)
   (f_code :initform nil)
   (f_country :initform nil)
   (f_isDefault :initform nil)))

    
(defun StreetAddress.jnew_0 ()
  (let ((this (make-instance 'StreetAddress)))
    (StreetAddress.jinit_0 this)
    this))

(defun StreetAddress.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
    
    (setf (slot-value this 'f_isDefault) nil)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun StreetAddress.jnew_1 (l_node)
  (let ((this (make-instance 'StreetAddress)))
    (StreetAddress.jinit_1 this l_node)
    this))

(defun StreetAddress.jinit_1 (this l_node)
  (JR.overload (list
    (list (function StreetAddress.jinit_1__1) (list "?" "L:Node"))
    (list (function StreetAddress.jinit_1__2) (list "?" "L:StreetAddress"))
    (list (function StreetAddress.jinit_1__3) (list "?" "L:HttpServletRequest"))
    (list (function StreetAddress.jinit_1__4) (list "?" "L:HashMap"))) this l_node))

(defun StreetAddress.jinit_1__1 (this l_node)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
    
    (setf (slot-value this 'f_isDefault) nil)
  (let (l_nameNode l_streetNode l_cityNode l_stateNode l_codeNode l_countryNode)
    (cl-block jreturn
        (setf l_nameNode (DomSearchHelper.jm_getNode_2 (StreetAddressData.jstatic_NAME) (jm_getChildNodes_0 l_node)))
        (setf (JR.lexicalField this 'f_name) (DomNodeHelper.jm_getTextNodeValue_1 l_nameNode))
        (setf l_streetNode (DomSearchHelper.jm_getNode_2 (StreetAddressData.jstatic_STREET) (jm_getChildNodes_0 l_node)))
        (setf (JR.lexicalField this 'f_street) (DomNodeHelper.jm_getTextNodeValue_1 l_streetNode))
        (setf l_cityNode (DomSearchHelper.jm_getNode_2 (StreetAddressData.jstatic_CITY) (jm_getChildNodes_0 l_node)))
        (setf (JR.lexicalField this 'f_city) (DomNodeHelper.jm_getTextNodeValue_1 l_cityNode))
        (setf l_stateNode (DomSearchHelper.jm_getNode_2 (StreetAddressData.jstatic_STATE) (jm_getChildNodes_0 l_node)))
        (setf (JR.lexicalField this 'f_state) (DomNodeHelper.jm_getTextNodeValue_1 l_stateNode))
        (setf l_codeNode (DomSearchHelper.jm_getNode_2 (StreetAddressData.jstatic_CODE) (jm_getChildNodes_0 l_node)))
        (setf (JR.lexicalField this 'f_code) (DomNodeHelper.jm_getTextNodeValue_1 l_codeNode))
        (setf l_countryNode (DomSearchHelper.jm_getNode_2 (StreetAddressData.jstatic_COUNTRY) (jm_getChildNodes_0 l_node)))
        (setf (JR.lexicalField this 'f_country) (DomNodeHelper.jm_getTextNodeValue_1 l_countryNode))
        (jm_log_0 this)))
  this)

    
(defun StreetAddress.jinit_1__2 (this l_streetAddress)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
    
    (setf (slot-value this 'f_isDefault) nil)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_id) (jm_getId_0 l_streetAddress))
        (setf (JR.lexicalField this 'f_name) (jm_getName_0 l_streetAddress))
        (setf (JR.lexicalField this 'f_street) (jm_getStreet_0 l_streetAddress))
        (setf (JR.lexicalField this 'f_city) (jm_getCity_0 l_streetAddress))
        (setf (JR.lexicalField this 'f_state) (jm_getState_0 l_streetAddress))
        (setf (JR.lexicalField this 'f_code) (jm_getCode_0 l_streetAddress))
        (setf (JR.lexicalField this 'f_country) (jm_getCountry_0 l_streetAddress))
        (setf (JR.lexicalField this 'f_isDefault) (jm_isDefault_0 l_streetAddress))
        (jm_log_0 this)))
  this)

    
(defun StreetAddress.jinit_1__3 (this l_request)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
    
    (setf (slot-value this 'f_isDefault) nil)
  (let ()
    (cl-block jreturn
        (jm_setId_1 this (jm_getParameter_1 l_request (StreetAddressData.jstatic_ID)))
        (jm_setName_1 this (jm_getParameter_1 l_request (StreetAddressData.jstatic_NAME)))
        (jm_setStreet_1 this (jm_getParameter_1 l_request (StreetAddressData.jstatic_STREET)))
        (jm_setCity_1 this (jm_getParameter_1 l_request (StreetAddressData.jstatic_CITY)))
        (jm_setState_1 this (jm_getParameter_1 l_request (StreetAddressData.jstatic_STATE)))
        (jm_setCode_1 this (jm_getParameter_1 l_request (StreetAddressData.jstatic_CODE)))
        (jm_setCountry_1 this (jm_getParameter_1 l_request (StreetAddressData.jstatic_COUNTRY)))
        (jm_log_0 this)))
  this)

    
(defun StreetAddress.jnew_6 (l_name l_street l_city l_state l_code l_country)
  (let ((this (make-instance 'StreetAddress)))
    (StreetAddress.jinit_6 this l_name l_street l_city l_state l_code l_country)
    this))

(defun StreetAddress.jinit_6 (this l_name l_street l_city l_state l_code l_country)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
    
    (setf (slot-value this 'f_isDefault) nil)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) l_name)
        (setf (JR.lexicalField this 'f_street) l_street)
        (setf (JR.lexicalField this 'f_city) l_city)
        (setf (JR.lexicalField this 'f_state) l_state)
        (setf (JR.lexicalField this 'f_code) l_code)
        (setf (JR.lexicalField this 'f_country) l_country)
        (jm_log_0 this)))
  this)

    
(defun StreetAddress.jinit_1__4 (this l_address)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
    
    (setf (slot-value this 'f_isDefault) nil)
  (let (l_def)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_id) (jm_get_1 l_address (StreetAddressData.jstatic_ID)))
        (setf (JR.lexicalField this 'f_name) (jm_get_1 l_address (StreetAddressData.jstatic_NAME)))
        (setf (JR.lexicalField this 'f_street) (jm_get_1 l_address (StreetAddressData.jstatic_STREET)))
        (setf (JR.lexicalField this 'f_city) (jm_get_1 l_address (StreetAddressData.jstatic_CITY)))
        (setf (JR.lexicalField this 'f_state) (jm_get_1 l_address (StreetAddressData.jstatic_STATE)))
        (setf (JR.lexicalField this 'f_code) (jm_get_1 l_address (StreetAddressData.jstatic_CODE)))
        (setf (JR.lexicalField this 'f_country) (jm_get_1 l_address (StreetAddressData.jstatic_COUNTRY)))
        (setf l_def (jm_get_1 l_address (StreetAddressData.jstatic_DEFAULT)))
        (if (and (not (null l_def)) (= (JR.compareTo l_def (StreetAddressData.jstatic_DEFAULT)) 0))
            (progn
            (setf (JR.lexicalField this 'f_isDefault) t))
            (progn
            (setf (JR.lexicalField this 'f_isDefault) nil)))
        (jm_log_0 this)))
  this)

    
(unless (fboundp 'jm_log_0) (cl-defgeneric jm_log_0 (this)))
(cl-defmethod jm_log_0 ((this StreetAddress))
  (let ()
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.unescape "Created Address: \\n") (JR.str (jm_toHashMap_0 this))) this "log"))))))

    
(unless (fboundp 'jm_setId_1) (cl-defgeneric jm_setId_1 (this p1)))
(cl-defmethod jm_setId_1 ((this StreetAddress) l_id)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_id) l_id))))

    
(unless (fboundp 'jm_setName_1) (cl-defgeneric jm_setName_1 (this p1)))
(cl-defmethod jm_setName_1 ((this StreetAddress) l_name)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) l_name))))

    
(unless (fboundp 'jm_setStreet_1) (cl-defgeneric jm_setStreet_1 (this p1)))
(cl-defmethod jm_setStreet_1 ((this StreetAddress) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_street) l_value))))

    
(unless (fboundp 'jm_setCity_1) (cl-defgeneric jm_setCity_1 (this p1)))
(cl-defmethod jm_setCity_1 ((this StreetAddress) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_city) l_value))))

    
(unless (fboundp 'jm_setState_1) (cl-defgeneric jm_setState_1 (this p1)))
(cl-defmethod jm_setState_1 ((this StreetAddress) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_state) l_value))))

    
(unless (fboundp 'jm_setCode_1) (cl-defgeneric jm_setCode_1 (this p1)))
(cl-defmethod jm_setCode_1 ((this StreetAddress) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_code) l_value))))

    
(unless (fboundp 'jm_setCountry_1) (cl-defgeneric jm_setCountry_1 (this p1)))
(cl-defmethod jm_setCountry_1 ((this StreetAddress) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_country) l_value))))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this StreetAddress))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))

    
(unless (fboundp 'jm_getStreet_0) (cl-defgeneric jm_getStreet_0 (this)))
(cl-defmethod jm_getStreet_0 ((this StreetAddress))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_street)))))

    
(unless (fboundp 'jm_getCity_0) (cl-defgeneric jm_getCity_0 (this)))
(cl-defmethod jm_getCity_0 ((this StreetAddress))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_city)))))

    
(unless (fboundp 'jm_getState_0) (cl-defgeneric jm_getState_0 (this)))
(cl-defmethod jm_getState_0 ((this StreetAddress))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_state)))))

    
(unless (fboundp 'jm_getCode_0) (cl-defgeneric jm_getCode_0 (this)))
(cl-defmethod jm_getCode_0 ((this StreetAddress))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_code)))))

    
(unless (fboundp 'jm_getCountry_0) (cl-defgeneric jm_getCountry_0 (this)))
(cl-defmethod jm_getCountry_0 ((this StreetAddress))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_country)))))

    
(unless (fboundp 'jm_getId_0) (cl-defgeneric jm_getId_0 (this)))
(cl-defmethod jm_getId_0 ((this StreetAddress))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_id)))))

    
(unless (fboundp 'jm_isDefault_0) (cl-defgeneric jm_isDefault_0 (this)))
(cl-defmethod jm_isDefault_0 ((this StreetAddress))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_isDefault)))))

    
(unless (fboundp 'jm_isEmpty_0) (cl-defgeneric jm_isEmpty_0 (this)))
(cl-defmethod jm_isEmpty_0 ((this StreetAddress))
  (let (l_EMPTY_STRING)
    (cl-block jreturn
        (setf l_EMPTY_STRING (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
        (if (and (and (and (and (and (and (and (and (and (and (and (null (jm_getName_0 this)) (= (JR.compareTo (jm_getName_0 this) l_EMPTY_STRING) 0)) (null (jm_getStreet_0 this))) (= (JR.compareTo (jm_getStreet_0 this) l_EMPTY_STRING) 0)) (null (jm_getCity_0 this))) (= (JR.compareTo (jm_getCity_0 this) l_EMPTY_STRING) 0)) (null (jm_getState_0 this))) (= (JR.compareTo (jm_getState_0 this) l_EMPTY_STRING) 0)) (null (jm_getCode_0 this))) (= (JR.compareTo (jm_getCode_0 this) l_EMPTY_STRING) 0)) (null (jm_getCountry_0 this))) (= (JR.compareTo (jm_getCountry_0 this) l_EMPTY_STRING) 0))
            (progn
            (cl-return-from jreturn t)))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this StreetAddress))
  (let (l_EMPTY_STRING)
    (cl-block jreturn
        (setf l_EMPTY_STRING (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
        (if (or (or (or (or (or (or (or (or (or (or (or (null (jm_getName_0 this)) (= (JR.compareTo (jm_getName_0 this) l_EMPTY_STRING) 0)) (null (jm_getStreet_0 this))) (= (JR.compareTo (jm_getStreet_0 this) l_EMPTY_STRING) 0)) (null (jm_getCity_0 this))) (= (JR.compareTo (jm_getCity_0 this) l_EMPTY_STRING) 0)) (null (jm_getState_0 this))) (= (JR.compareTo (jm_getState_0 this) l_EMPTY_STRING) 0)) (null (jm_getCode_0 this))) (= (JR.compareTo (jm_getCode_0 this) l_EMPTY_STRING) 0)) (null (jm_getCountry_0 this))) (= (JR.compareTo (jm_getCountry_0 this) l_EMPTY_STRING) 0))
            (progn
            (cl-return-from jreturn nil)))
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_validationInfo_0) (cl-defgeneric jm_validationInfo_0 (this)))
(cl-defmethod jm_validationInfo_0 ((this StreetAddress))
  (let (l_stringBuffer l_stringValidationUtil)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer "Address Failed To Validate - All fields must contain data.<br></br>")
        (setf l_stringValidationUtil (StringValidationUtil.jm_getInstance_0))
        (if (not (jm_isValidRequired_3 l_stringValidationUtil (jm_getName_0 this) (StreetAddressData.jstatic_MIN) (StreetAddressData.jstatic_MAX)))
            (progn
            (jm_append_1 l_stringBuffer "Please enter a valid name")
            (jm_append_1 l_stringBuffer "<br></br>")))
        (if (not (jm_isValidRequired_3 l_stringValidationUtil (jm_getStreet_0 this) (StreetAddressData.jstatic_MIN) (StreetAddressData.jstatic_MAX)))
            (progn
            (jm_append_1 l_stringBuffer "Please enter a valid street")
            (jm_append_1 l_stringBuffer "<br></br>")))
        (if (not (jm_isValidRequired_3 l_stringValidationUtil (jm_getCity_0 this) (StreetAddressData.jstatic_MIN) (StreetAddressData.jstatic_MAX)))
            (progn
            (jm_append_1 l_stringBuffer "Please enter a valid city")
            (jm_append_1 l_stringBuffer "<br></br>")))
        (if (not (jm_isValidRequired_3 l_stringValidationUtil (jm_getState_0 this) (StreetAddressData.jstatic_MIN) (StreetAddressData.jstatic_MAX)))
            (progn
            (jm_append_1 l_stringBuffer "Please enter a valid state")
            (jm_append_1 l_stringBuffer "<br></br>")))
        (if (not (jm_isValidRequired_3 l_stringValidationUtil (jm_getCode_0 this) (StreetAddressData.jstatic_MIN) (StreetAddressData.jstatic_MAX)))
            (progn
            (jm_append_1 l_stringBuffer "Please enter a valid zipcode")
            (jm_append_1 l_stringBuffer "<br></br>")))
        (if (not (jm_isValidRequired_3 l_stringValidationUtil (jm_getCountry_0 this) (StreetAddressData.jstatic_MIN) (StreetAddressData.jstatic_MAX)))
            (progn
            (jm_append_1 l_stringBuffer "Please enter a valid country")
            (jm_append_1 l_stringBuffer "<br></br>")))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_toValidationInfoDoc_0) (cl-defgeneric jm_toValidationInfoDoc_0 (this)))
(cl-defmethod jm_toValidationInfoDoc_0 ((this StreetAddress))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toValidationInfoNode_1) (cl-defgeneric jm_toValidationInfoNode_1 (this p1)))
(cl-defmethod jm_toValidationInfoNode_1 ((this StreetAddress) l_document)
  (let (l_node l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_node (jm_createElement_1 l_document (StreetAddressData.jstatic_FORM)))
            (jm_appendChild_1 l_node (jm_toXmlNode_1 this l_document))
            (cl-return-from jreturn l_node)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGINGERROR))
                (progn
                (setf l_commonStrings (CommonStrings.jm_getInstance_0))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this "toValidationInfoNode" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_toHashMap_0) (cl-defgeneric jm_toHashMap_0 (this)))
(cl-defmethod jm_toHashMap_0 ((this StreetAddress))
  (let (l_hashMap)
    (cl-block jreturn
        (setf l_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_hashMap (StreetAddressData.jstatic_ID) (JR.lexicalField this 'f_id))
        (jm_put_2 l_hashMap (StreetAddressData.jstatic_NAME) (JR.lexicalField this 'f_name))
        (jm_put_2 l_hashMap (StreetAddressData.jstatic_STREET) (JR.lexicalField this 'f_street))
        (jm_put_2 l_hashMap (StreetAddressData.jstatic_CITY) (JR.lexicalField this 'f_city))
        (jm_put_2 l_hashMap (StreetAddressData.jstatic_STATE) (JR.lexicalField this 'f_state))
        (jm_put_2 l_hashMap (StreetAddressData.jstatic_CODE) (JR.lexicalField this 'f_code))
        (jm_put_2 l_hashMap (StreetAddressData.jstatic_COUNTRY) (JR.lexicalField this 'f_country))
        (cl-return-from jreturn l_hashMap))))

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this StreetAddress) l_document)
  (let (l_stringUtil l_hashMap l_keySet l_keyArray l_size l_node l_name l_value l_i)
    (cl-block jreturn
        (setf l_stringUtil (StringUtil.jm_getInstance_0))
        (setf l_hashMap (jm_toHashMap_0 this))
        (setf l_keySet (jm_keySet_0 l_hashMap))
        (setf l_keyArray (jm_toArray_0 l_keySet))
        (setf l_size (length l_keyArray))
        (setf l_node (jm_createElement_1 l_document (StreetAddressData.jstatic_ADDRESS)))
        (progn
            (setf l_i 0)
            (cl-block jbreak (while (< l_i l_size)
                (cl-block jcontinue
            (setf l_name (aref l_keyArray l_i))
            (setf l_value (jm_getNonNull_1 l_stringUtil (jm_get_1 l_hashMap l_name)))
            (jm_appendChild_1 l_node (ModDomHelper.jm_createNameValueNodes_3 l_document l_name l_value)))
                (setf l_i (JR.i32 (+ l_i 1))))))
        (cl-return-from jreturn l_node))))


(JR.classPackage "StreetAddress" "org.allbinary.business.user.address")

