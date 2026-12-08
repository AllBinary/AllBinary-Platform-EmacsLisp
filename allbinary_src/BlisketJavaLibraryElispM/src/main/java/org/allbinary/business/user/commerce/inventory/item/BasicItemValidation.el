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
;;;; package org.allbinary.business.user.commerce.inventory.item

(defclass BasicItemValidation (Validation)
  ((f_logUtil :initform nil)
   (f_MAXWEIGHT :initform 0)
   (f_MAXPRICE :initform 0)
   (f_itemInterface :initform nil)))

    
(defun BasicItemValidation.jnew_1 (l_itemInterface)
  (let ((this (make-instance 'BasicItemValidation)))
    (BasicItemValidation.jinit_1 this l_itemInterface)
    this))

(defun BasicItemValidation.jinit_1 (this l_itemInterface)
  (JR.superInit "Validation" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_MAXWEIGHT) 14)
    (setf (slot-value this 'f_MAXPRICE) 14)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_itemInterface) l_itemInterface)))
  this)

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this BasicItemValidation))
  (let (l_stringValidationUtil)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (or (or (null (jm_getId_0 (JR.lexicalField this 'f_itemInterface))) (< (jm_length_0 (jm_getId_0 (JR.lexicalField this 'f_itemInterface))) 1)) (> (jm_length_0 (jm_getId_0 (JR.lexicalField this 'f_itemInterface))) (AbSqlData.jstatic_MAXNUM)))
                (progn
                (cl-return-from jreturn nil)))
            (setf l_stringValidationUtil (StringValidationUtil.jm_getInstance_0))
            (if (and (not (null (jm_getId_0 (JR.lexicalField this 'f_itemInterface)))) (not (jm_isNumber_1 l_stringValidationUtil (jm_getId_0 (JR.lexicalField this 'f_itemInterface)))))
                (progn
                (cl-return-from jreturn nil)))
            (if (or (or (null (jm_getNumber_0 (JR.lexicalField this 'f_itemInterface))) (< (jm_length_0 (jm_getNumber_0 (JR.lexicalField this 'f_itemInterface))) 1)) (> (jm_length_0 (jm_getNumber_0 (JR.lexicalField this 'f_itemInterface))) (AbSqlData.jstatic_MAXNUM)))
                (progn
                (cl-return-from jreturn nil)))
            (if (and (not (null (jm_getNumber_0 (JR.lexicalField this 'f_itemInterface)))) (not (jm_isNumber_1 l_stringValidationUtil (jm_getNumber_0 (JR.lexicalField this 'f_itemInterface)))))
                (progn
                (cl-return-from jreturn nil)))
            (if (or (or (null (jm_getInBaskets_0 (JR.lexicalField this 'f_itemInterface))) (< (jm_length_0 (jm_getInBaskets_0 (JR.lexicalField this 'f_itemInterface))) 1)) (> (jm_length_0 (jm_getInBaskets_0 (JR.lexicalField this 'f_itemInterface))) (AbSqlData.jstatic_MAXNUM)))
                (progn
                (cl-return-from jreturn nil)))
            (if (and (not (null (jm_getInBaskets_0 (JR.lexicalField this 'f_itemInterface)))) (not (jm_isNumber_1 l_stringValidationUtil (jm_getInBaskets_0 (JR.lexicalField this 'f_itemInterface)))))
                (progn
                (cl-return-from jreturn nil)))
            (if (or (or (null (jm_getWeight_0 (JR.lexicalField this 'f_itemInterface))) (< (jm_length_0 (jm_getWeight_0 (JR.lexicalField this 'f_itemInterface))) 1)) (> (jm_length_0 (jm_getWeight_0 (JR.lexicalField this 'f_itemInterface))) (JR.lexicalField this 'f_MAXWEIGHT)))
                (progn
                (cl-return-from jreturn nil)))
            (if (and (not (null (jm_getWeight_0 (JR.lexicalField this 'f_itemInterface)))) (not (jm_isNumber_1 l_stringValidationUtil (jm_getWeight_0 (JR.lexicalField this 'f_itemInterface)))))
                (progn
                (cl-return-from jreturn nil)))
            (if (or (or (null (jm_getEnabled_0 (JR.lexicalField this 'f_itemInterface))) (< (jm_length_0 (jm_getEnabled_0 (JR.lexicalField this 'f_itemInterface))) 1)) (> (jm_length_0 (jm_getEnabled_0 (JR.lexicalField this 'f_itemInterface))) (AbSqlData.jstatic_MAXSTRING)))
                (progn
                (cl-return-from jreturn nil)))
            (if (or (or (null (jm_getNewOrUsed_0 (JR.lexicalField this 'f_itemInterface))) (< (jm_length_0 (jm_getNewOrUsed_0 (JR.lexicalField this 'f_itemInterface))) 1)) (> (jm_length_0 (jm_getNewOrUsed_0 (JR.lexicalField this 'f_itemInterface))) (AbSqlData.jstatic_MAXSTRING)))
                (progn
                (cl-return-from jreturn nil)))
            (if (or (or (null (jm_getSummary_0 (JR.lexicalField this 'f_itemInterface))) (< (jm_length_0 (jm_getSummary_0 (JR.lexicalField this 'f_itemInterface))) 1)) (> (jm_length_0 (jm_getSummary_0 (JR.lexicalField this 'f_itemInterface))) (AbSqlData.jstatic_MAXSTRING)))
                (progn
                (cl-return-from jreturn nil)))
            (if (or (or (null (jm_getDescription_0 (JR.lexicalField this 'f_itemInterface))) (< (jm_length_0 (jm_getDescription_0 (JR.lexicalField this 'f_itemInterface))) 1)) (> (jm_length_0 (jm_getDescription_0 (JR.lexicalField this 'f_itemInterface))) (AbSqlData.jstatic_MAXBLOB)))
                (progn
                (cl-return-from jreturn nil)))
            (if (or (or (null (jm_getKeywords_0 (JR.lexicalField this 'f_itemInterface))) (< (jm_length_0 (jm_getKeywords_0 (JR.lexicalField this 'f_itemInterface))) 1)) (> (jm_length_0 (jm_getKeywords_0 (JR.lexicalField this 'f_itemInterface))) (AbSqlData.jstatic_MAXSTRING)))
                (progn
                (cl-return-from jreturn nil)))
            (if (or (or (null (jm_getCategory_0 (JR.lexicalField this 'f_itemInterface))) (< (jm_length_0 (jm_getCategory_0 (JR.lexicalField this 'f_itemInterface))) 1)) (> (jm_length_0 (jm_getCategory_0 (JR.lexicalField this 'f_itemInterface))) (AbSqlData.jstatic_MAXSTRING)))
                (progn
                (cl-return-from jreturn nil)))
            (if (or (or (null (jm_getType_0 (JR.lexicalField this 'f_itemInterface))) (< (jm_length_0 (jm_getType_0 (JR.lexicalField this 'f_itemInterface))) 1)) (> (jm_length_0 (jm_getType_0 (JR.lexicalField this 'f_itemInterface))) (AbSqlData.jstatic_MAXSTRING)))
                (progn
                (cl-return-from jreturn nil)))
            (if (or (null (jm_getPrice_0 (JR.lexicalField this 'f_itemInterface))) (not (jm_isValid_0 (jm_getPrice_0 (JR.lexicalField this 'f_itemInterface)))))
                (progn
                (cl-return-from jreturn nil)))
            (if (or (or (null (jm_getCustoms_0 (JR.lexicalField this 'f_itemInterface))) (< (jm_length_0 (jm_getCustoms_0 (JR.lexicalField this 'f_itemInterface))) 1)) (> (jm_length_0 (jm_getCustoms_0 (JR.lexicalField this 'f_itemInterface))) (AbSqlData.jstatic_MAXNUM)))
                (progn
                (cl-return-from jreturn nil)))
            (if (or (or (null (jm_getDownloads_0 (JR.lexicalField this 'f_itemInterface))) (< (jm_length_0 (jm_getDownloads_0 (JR.lexicalField this 'f_itemInterface))) 1)) (> (jm_length_0 (jm_getDownloads_0 (JR.lexicalField this 'f_itemInterface))) (AbSqlData.jstatic_MAXNUM)))
                (progn
                (cl-return-from jreturn nil)))
            (if (or (or (null (jm_getGroups_0 (JR.lexicalField this 'f_itemInterface))) (< (jm_length_0 (jm_getGroups_0 (JR.lexicalField this 'f_itemInterface))) 1)) (> (jm_length_0 (jm_getGroups_0 (JR.lexicalField this 'f_itemInterface))) (AbSqlData.jstatic_MAXNUM)))
                (progn
                (cl-return-from jreturn nil)))
            (if (or (or (null (jm_getOptions_0 (JR.lexicalField this 'f_itemInterface))) (< (jm_length_0 (jm_getOptions_0 (JR.lexicalField this 'f_itemInterface))) 1)) (> (jm_length_0 (jm_getOptions_0 (JR.lexicalField this 'f_itemInterface))) (AbSqlData.jstatic_MAXNUM)))
                (progn
                (cl-return-from jreturn nil)))
            (if (or (or (null (jm_getPermissions_0 (JR.lexicalField this 'f_itemInterface))) (< (jm_length_0 (jm_getPermissions_0 (JR.lexicalField this 'f_itemInterface))) 1)) (> (jm_length_0 (jm_getPermissions_0 (JR.lexicalField this 'f_itemInterface))) (AbSqlData.jstatic_MAXNUM)))
                (progn
                (cl-return-from jreturn nil)))
            (if (or (or (null (jm_getSpecials_0 (JR.lexicalField this 'f_itemInterface))) (< (jm_length_0 (jm_getSpecials_0 (JR.lexicalField this 'f_itemInterface))) 1)) (> (jm_length_0 (jm_getSpecials_0 (JR.lexicalField this 'f_itemInterface))) (AbSqlData.jstatic_MAXNUM)))
                (progn
                (cl-return-from jreturn nil)))
            (cl-return-from jreturn t)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to validate form" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_validationInfo_0) (cl-defgeneric jm_validationInfo_0 (this)))
(cl-defmethod jm_validationInfo_0 ((this BasicItemValidation))
  (let (l_stringBuffer l_stringValidationUtil)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (if (or (or (null (jm_getId_0 (JR.lexicalField this 'f_itemInterface))) (< (jm_length_0 (jm_getId_0 (JR.lexicalField this 'f_itemInterface))) 1)) (> (jm_length_0 (jm_getId_0 (JR.lexicalField this 'f_itemInterface))) (AbSqlData.jstatic_MAXNUM)))
                (progn
                (jm_append_1 l_stringBuffer (JR.concat (JR.concat "Id is invalid. Must be number < " (JR.str (AbSqlData.jstatic_MAXNUM))) " and > 0 digits.<br />"))))
            (setf l_stringValidationUtil (StringValidationUtil.jm_getInstance_0))
            (if (and (not (null (jm_getId_0 (JR.lexicalField this 'f_itemInterface)))) (not (jm_isNumber_1 l_stringValidationUtil (jm_getId_0 (JR.lexicalField this 'f_itemInterface)))))
                (progn
                (jm_append_1 l_stringBuffer "Id is invalid. Must be > 0.<br />")))
            (if (or (or (null (jm_getNumber_0 (JR.lexicalField this 'f_itemInterface))) (< (jm_length_0 (jm_getNumber_0 (JR.lexicalField this 'f_itemInterface))) 1)) (> (jm_length_0 (jm_getNumber_0 (JR.lexicalField this 'f_itemInterface))) (AbSqlData.jstatic_MAXNUM)))
                (progn
                (jm_append_1 l_stringBuffer (JR.concat (JR.concat "Number of items is invalid. Must be number < " (JR.str (AbSqlData.jstatic_MAXNUM))) " and > 0 digits.<br />"))))
            (if (and (not (null (jm_getNumber_0 (JR.lexicalField this 'f_itemInterface)))) (not (jm_isNumber_1 l_stringValidationUtil (jm_getNumber_0 (JR.lexicalField this 'f_itemInterface)))))
                (progn
                (jm_append_1 l_stringBuffer "Number of items value is not a valid number.<br />")))
            (if (or (or (null (jm_getInBaskets_0 (JR.lexicalField this 'f_itemInterface))) (< (jm_length_0 (jm_getInBaskets_0 (JR.lexicalField this 'f_itemInterface))) 1)) (> (jm_length_0 (jm_getInBaskets_0 (JR.lexicalField this 'f_itemInterface))) (AbSqlData.jstatic_MAXNUM)))
                (progn
                (jm_append_1 l_stringBuffer (JR.concat (JR.concat "Number in baskets is invalid. Must be < " (JR.str (AbSqlData.jstatic_MAXNUM))) " and > 0 digits.<br />"))))
            (if (and (not (null (jm_getInBaskets_0 (JR.lexicalField this 'f_itemInterface)))) (not (jm_isNumber_1 l_stringValidationUtil (jm_getInBaskets_0 (JR.lexicalField this 'f_itemInterface)))))
                (progn
                (jm_append_1 l_stringBuffer "In Baskets value is not a valid number.<br />")))
            (if (or (or (null (jm_getWeight_0 (JR.lexicalField this 'f_itemInterface))) (< (jm_length_0 (jm_getWeight_0 (JR.lexicalField this 'f_itemInterface))) 1)) (> (jm_length_0 (jm_getWeight_0 (JR.lexicalField this 'f_itemInterface))) (JR.lexicalField this 'f_MAXWEIGHT)))
                (progn
                (jm_append_1 l_stringBuffer (JR.concat (JR.concat "Weight value is invalid. Must be < " (JR.str (JR.lexicalField this 'f_MAXWEIGHT))) " and > 0 digits.<br />"))))
            (if (and (not (null (jm_getWeight_0 (JR.lexicalField this 'f_itemInterface)))) (not (jm_isNumber_1 l_stringValidationUtil (jm_getWeight_0 (JR.lexicalField this 'f_itemInterface)))))
                (progn
                (jm_append_1 l_stringBuffer "Weight value is not a valid number.<br />")))
            (if (or (or (null (jm_getEnabled_0 (JR.lexicalField this 'f_itemInterface))) (< (jm_length_0 (jm_getEnabled_0 (JR.lexicalField this 'f_itemInterface))) 1)) (> (jm_length_0 (jm_getEnabled_0 (JR.lexicalField this 'f_itemInterface))) (AbSqlData.jstatic_MAXSTRING)))
                (progn
                (jm_append_1 l_stringBuffer (JR.concat (JR.concat "For Sale value is invalid. Must be < " (JR.str (AbSqlData.jstatic_MAXSTRING))) " and > 0 characters long.<br />"))))
            (if (or (or (null (jm_getNewOrUsed_0 (JR.lexicalField this 'f_itemInterface))) (< (jm_length_0 (jm_getNewOrUsed_0 (JR.lexicalField this 'f_itemInterface))) 1)) (> (jm_length_0 (jm_getNewOrUsed_0 (JR.lexicalField this 'f_itemInterface))) (AbSqlData.jstatic_MAXSTRING)))
                (progn
                (jm_append_1 l_stringBuffer (JR.concat (JR.concat "New Or Used value is invalid. Must be < " (JR.str (AbSqlData.jstatic_MAXSTRING))) " and > 0 characters long.<br />"))))
            (if (or (or (null (jm_getSummary_0 (JR.lexicalField this 'f_itemInterface))) (< (jm_length_0 (jm_getSummary_0 (JR.lexicalField this 'f_itemInterface))) 1)) (> (jm_length_0 (jm_getSummary_0 (JR.lexicalField this 'f_itemInterface))) (AbSqlData.jstatic_MAXSTRING)))
                (progn
                (jm_append_1 l_stringBuffer (JR.concat (JR.concat "Summary value is invalid. Must be < " (JR.str (AbSqlData.jstatic_MAXSTRING))) " and > 0 characters long.<br />"))))
            (if (or (or (null (jm_getDescription_0 (JR.lexicalField this 'f_itemInterface))) (< (jm_length_0 (jm_getDescription_0 (JR.lexicalField this 'f_itemInterface))) 1)) (> (jm_length_0 (jm_getDescription_0 (JR.lexicalField this 'f_itemInterface))) (AbSqlData.jstatic_MAXBLOB)))
                (progn
                (jm_append_1 l_stringBuffer (JR.concat (JR.concat "Description value is invalid. Must be < " (JR.str (AbSqlData.jstatic_MAXBLOB))) " and > 0 characters long.<br />"))))
            (if (or (or (null (jm_getKeywords_0 (JR.lexicalField this 'f_itemInterface))) (< (jm_length_0 (jm_getKeywords_0 (JR.lexicalField this 'f_itemInterface))) 1)) (> (jm_length_0 (jm_getKeywords_0 (JR.lexicalField this 'f_itemInterface))) (AbSqlData.jstatic_MAXSTRING)))
                (progn
                (jm_append_1 l_stringBuffer (JR.concat (JR.concat "Keywords value is invalid. Must be < " (JR.str (AbSqlData.jstatic_MAXSTRING))) " and > 0 characters long.<br />"))))
            (if (or (or (null (jm_getCategory_0 (JR.lexicalField this 'f_itemInterface))) (< (jm_length_0 (jm_getCategory_0 (JR.lexicalField this 'f_itemInterface))) 1)) (> (jm_length_0 (jm_getCategory_0 (JR.lexicalField this 'f_itemInterface))) (AbSqlData.jstatic_MAXSTRING)))
                (progn
                (jm_append_1 l_stringBuffer (JR.concat (JR.concat "Category value is invalid. Must be < " (JR.str (AbSqlData.jstatic_MAXSTRING))) " and > 0 characters long.<br />"))))
            (if (or (or (null (jm_getType_0 (JR.lexicalField this 'f_itemInterface))) (< (jm_length_0 (jm_getType_0 (JR.lexicalField this 'f_itemInterface))) 1)) (> (jm_length_0 (jm_getType_0 (JR.lexicalField this 'f_itemInterface))) (AbSqlData.jstatic_MAXSTRING)))
                (progn
                (jm_append_1 l_stringBuffer (JR.concat (JR.concat "Type value is invalid. Must be < " (JR.str (AbSqlData.jstatic_MAXSTRING))) " and > 0 characters long.<br />"))))
            (if (or (null (jm_getPrice_0 (JR.lexicalField this 'f_itemInterface))) (not (jm_isValid_0 (jm_getPrice_0 (JR.lexicalField this 'f_itemInterface)))))
                (progn
                (jm_append_1 l_stringBuffer (JR.concat (JR.concat "Price value is invalid. Must be < " (JR.str (JR.lexicalField this 'f_MAXPRICE))) " and > 0 in length.<br />"))))
            (if (or (or (null (jm_getCustoms_0 (JR.lexicalField this 'f_itemInterface))) (< (jm_length_0 (jm_getCustoms_0 (JR.lexicalField this 'f_itemInterface))) 1)) (> (jm_length_0 (jm_getCustoms_0 (JR.lexicalField this 'f_itemInterface))) (AbSqlData.jstatic_MAXNUM)))
                (progn
                (jm_append_1 l_stringBuffer (JR.concat (JR.concat "Custom items value is invalid. Must be number < " (JR.str (AbSqlData.jstatic_MAXNUM))) " and > 0 digits.<br />"))))
            (if (or (or (null (jm_getDownloads_0 (JR.lexicalField this 'f_itemInterface))) (< (jm_length_0 (jm_getDownloads_0 (JR.lexicalField this 'f_itemInterface))) 1)) (> (jm_length_0 (jm_getDownloads_0 (JR.lexicalField this 'f_itemInterface))) (AbSqlData.jstatic_MAXNUM)))
                (progn
                (jm_append_1 l_stringBuffer (JR.concat (JR.concat "Downloadable item value is invalid. Must be number < " (JR.str (AbSqlData.jstatic_MAXNUM))) " and > 0 digits.<br />"))))
            (if (or (or (null (jm_getGroups_0 (JR.lexicalField this 'f_itemInterface))) (< (jm_length_0 (jm_getGroups_0 (JR.lexicalField this 'f_itemInterface))) 1)) (> (jm_length_0 (jm_getGroups_0 (JR.lexicalField this 'f_itemInterface))) (AbSqlData.jstatic_MAXNUM)))
                (progn
                (jm_append_1 l_stringBuffer (JR.concat (JR.concat "Group item value is invalid. Must be number < " (JR.str (AbSqlData.jstatic_MAXNUM))) " and > 0 digits.<br />"))))
            (if (or (or (null (jm_getOptions_0 (JR.lexicalField this 'f_itemInterface))) (< (jm_length_0 (jm_getOptions_0 (JR.lexicalField this 'f_itemInterface))) 1)) (> (jm_length_0 (jm_getOptions_0 (JR.lexicalField this 'f_itemInterface))) (AbSqlData.jstatic_MAXNUM)))
                (progn
                (jm_append_1 l_stringBuffer (JR.concat (JR.concat "Option item value is invalid. Must be number < " (JR.str (AbSqlData.jstatic_MAXNUM))) " and > 0 digits.<br />"))))
            (if (or (or (null (jm_getPermissions_0 (JR.lexicalField this 'f_itemInterface))) (< (jm_length_0 (jm_getPermissions_0 (JR.lexicalField this 'f_itemInterface))) 1)) (> (jm_length_0 (jm_getPermissions_0 (JR.lexicalField this 'f_itemInterface))) (AbSqlData.jstatic_MAXNUM)))
                (progn
                (jm_append_1 l_stringBuffer (JR.concat (JR.concat "Permission item value is invalid. Must be number < " (JR.str (AbSqlData.jstatic_MAXNUM))) " and > 0 digits.<br />"))))
            (if (or (or (null (jm_getSpecials_0 (JR.lexicalField this 'f_itemInterface))) (< (jm_length_0 (jm_getSpecials_0 (JR.lexicalField this 'f_itemInterface))) 1)) (> (jm_length_0 (jm_getSpecials_0 (JR.lexicalField this 'f_itemInterface))) (AbSqlData.jstatic_MAXNUM)))
                (progn
                (jm_append_1 l_stringBuffer (JR.concat (JR.concat "Special item value is invalid. Must be number < " (JR.str (AbSqlData.jstatic_MAXNUM))) " and > 0 digits.<br />"))))
            (cl-return-from jreturn (jm_toString_0 l_stringBuffer))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to generate validation error info" this "validationInfo()" l_e)))
            (cl-return-from jreturn "Error Validating Form"))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_toValidationInfoDoc_0) (cl-defgeneric jm_toValidationInfoDoc_0 (this)))
(cl-defmethod jm_toValidationInfoDoc_0 ((this BasicItemValidation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toValidationInfoNode_1) (cl-defgeneric jm_toValidationInfoNode_1 (this p1)))
(cl-defmethod jm_toValidationInfoNode_1 ((this BasicItemValidation) l_document)
  (if (or (and l_document (with-no-warnings (cl-next-method-p)) (cl-find-class 'Document) (not (JR.instanceOf l_document 'Document)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil)))))
(JR.inheritStatics "BasicItemValidation" "Validation")


(JR.classPackage "BasicItemValidation" "org.allbinary.business.user.commerce.inventory.item")

