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
;;;; package org.allbinary.business.user.commerce.money.tax.modules

(defclass SimpleStateTaxModule (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_streetAddress :initform nil)
   (f_storeFrontInterface :initform nil)
   (f_ALL :initform nil)
   (f_STATETAXPATH :initform nil)
   (f_STATETAXFILE :initform nil)
   (f_document :initform nil)))

(JR.registerInterfaces (quote SimpleStateTaxModule) (quote (TaxModuleInterface )))

    
(defun SimpleStateTaxModule.jnew_0 ()
  (let ((this (make-instance 'SimpleStateTaxModule)))
    (SimpleStateTaxModule.jinit_0 this)
    this))

(defun SimpleStateTaxModule.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
    (setf (slot-value this 'f_ALL) (slot-value (CommonPhoneStrings.jm_getInstance_0) 'f_STAR))
    (setf (slot-value this 'f_STATETAXPATH) "/generic/taxes/")
    (setf (slot-value this 'f_STATETAXFILE) "stateTaxation.xml")
    
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getTaxRate_2) (cl-defgeneric jm_getTaxRate_2 (this p1 p2)))
(cl-defmethod jm_getTaxRate_2 ((this SimpleStateTaxModule) l_streetAddress l_storeFrontInterface)
  (let (l_fileAbPath l_data l_state l_country l_nodeList l_node l_taxNodeChildren l_streetAddressNode l_taxableStreetAddress l_stringValidationUtil l_rateNode l_taxRate l_taxRateFloat l_index)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_streetAddress) l_streetAddress)
        (setf (JR.lexicalField this 'f_storeFrontInterface) l_storeFrontInterface)
        (setf l_fileAbPath (AbPath.jnew_2 (JR.concat (JR.concat (JR.concat (URLGLOBALS.jm_getMainPath_0) (slot-value (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0) 'f_XSLPATH)) (jm_getName_0 (JR.lexicalField this 'f_storeFrontInterface))) (JR.lexicalField this 'f_STATETAXPATH)) (JR.lexicalField this 'f_STATETAXFILE)))
        (setf l_data (jm_get_1 (CryptFileReader.jnew_2 (slot-value (TransformInfoObjectConfigData.jm_getInstance_0) 'f_UNCRYPTED_EXTENSION) (slot-value (TransformInfoObjectConfigData.jm_getInstance_0) 'f_ENCRYPTED_EXTENSION)) l_fileAbPath))
        (setf (JR.lexicalField this 'f_document) (DomDocumentHelper.jm_create_1 l_data))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAX))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Tax Doc: " (XmlDocumentHelper.jm_toString_1 (JR.lexicalField this 'f_document))) this "getTaxRate")))
        (setf l_state (jm_getState_0 (JR.lexicalField this 'f_streetAddress)))
        (setf l_country (jm_getCountry_0 (JR.lexicalField this 'f_streetAddress)))
        (setf l_state (JR.toUpperCase l_state))
        (setf l_nodeList (jm_getElementsByTagName_1 (JR.lexicalField this 'f_document) (TaxData.jstatic_NAME)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (jm_getLength_0 l_nodeList))
                (cl-block jcontinue
            (setf l_node (jm_item_1 l_nodeList l_index))
            (setf l_taxNodeChildren (jm_getChildNodes_0 l_node))
            (setf l_streetAddressNode (DomSearchHelper.jm_getNode_2 (StreetAddressData.jstatic_NAME) l_taxNodeChildren))
            (setf l_taxableStreetAddress (StreetAddress.jnew_1 l_streetAddressNode))
            (setf l_stringValidationUtil (StringValidationUtil.jm_getInstance_0))
            (if (and (and (not (jm_isEmpty_1 l_stringValidationUtil l_country)) (not (jm_isEmpty_1 l_stringValidationUtil (jm_getCountry_0 l_taxableStreetAddress)))) (= (JR.compareTo l_country (jm_getCountry_0 l_taxableStreetAddress)) 0))
                (progn
                (if (and (and (not (null l_state)) (not (null (jm_getState_0 l_taxableStreetAddress)))) (= (JR.compareTo l_state (jm_getState_0 l_taxableStreetAddress)) 0))
                    (progn
                    (setf l_rateNode (DomSearchHelper.jm_getNode_2 (TaxData.jstatic_RATE) l_taxNodeChildren))
                    (setf l_taxRate (DomNodeHelper.jm_getTextNodeValue_1 l_rateNode))
                    (setf l_taxRateFloat (* (float (jm_floatValue_0 l_taxRate)) 0.01))
                    (cl-return-from jreturn l_taxRateFloat))))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn 0))))

    
(unless (fboundp 'jm_isValid_2) (cl-defgeneric jm_isValid_2 (this p1 p2)))
(cl-defmethod jm_isValid_2 ((this SimpleStateTaxModule) l_streetAddress l_storeFrontInterface)
  (let (l_fileAbPath l_data l_country l_rootNode l_nodeList l_node l_taxNodeChildren l_streetAddressNode l_stringBuffer l_taxableStreetAddress l_stringValidationUtil l_state l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf (JR.lexicalField this 'f_streetAddress) l_streetAddress)
            (setf (JR.lexicalField this 'f_storeFrontInterface) l_storeFrontInterface)
            (setf l_fileAbPath (AbPath.jnew_2 (JR.concat (JR.concat (JR.concat (URLGLOBALS.jm_getMainPath_0) (slot-value (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0) 'f_XSLPATH)) (jm_getName_0 (JR.lexicalField this 'f_storeFrontInterface))) (JR.lexicalField this 'f_STATETAXPATH)) (JR.lexicalField this 'f_STATETAXFILE)))
            (setf l_data (jm_get_1 (CryptFileReader.jnew_2 (slot-value (TransformInfoObjectConfigData.jm_getInstance_0) 'f_UNCRYPTED_EXTENSION) (slot-value (TransformInfoObjectConfigData.jm_getInstance_0) 'f_ENCRYPTED_EXTENSION)) l_fileAbPath))
            (setf (JR.lexicalField this 'f_document) (DomDocumentHelper.jm_create_1 l_data))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAX))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Tax Doc: " (XmlDocumentHelper.jm_toString_1 (JR.lexicalField this 'f_document))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID))))
            (setf l_country (jm_getCountry_0 (JR.lexicalField this 'f_streetAddress)))
            (setf l_rootNode (jm_item_1 (jm_getElementsByTagName_1 (JR.lexicalField this 'f_document) (slot-value (TransformInfoObjectConfigData.jm_getInstance_0) 'f_NAME)) 0))
            (setf l_nodeList (jm_getElementsByTagName_1 (JR.lexicalField this 'f_document) (TaxData.jstatic_NAME)))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index (jm_getLength_0 l_nodeList))
                    (cl-block jcontinue
                (setf l_node (jm_item_1 l_nodeList l_index))
                (setf l_taxNodeChildren (jm_getChildNodes_0 l_node))
                (setf l_streetAddressNode (DomSearchHelper.jm_getNode_2 (StreetAddressData.jstatic_NAME) l_taxNodeChildren))
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAX))
                    (progn
                    (setf l_stringBuffer (StringMaker.jnew_0))
                    (jm_append_1 l_stringBuffer "StreetAddress Node: ")
                    (jm_append_1 l_stringBuffer (jm_getNodeName_0 l_streetAddressNode))
                    (jm_append_1 l_stringBuffer " Value: ")
                    (jm_append_1 l_stringBuffer (jm_getNodeValue_0 l_streetAddressNode))
                    (jm_append_1 l_stringBuffer " Number Of Children: ")
                    (jm_appendint_1 l_stringBuffer (JR.i32 (jm_getLength_0 (jm_getChildNodes_0 l_streetAddressNode))))
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID))))
                (setf l_taxableStreetAddress (StreetAddress.jnew_1 l_streetAddressNode))
                (setf l_stringValidationUtil (StringValidationUtil.jm_getInstance_0))
                (if (and (and (not (jm_isEmpty_1 l_stringValidationUtil l_country)) (not (jm_isEmpty_1 l_stringValidationUtil (jm_getCountry_0 l_taxableStreetAddress)))) (= (jm_compareTo_1 (jm_getCountry_0 l_taxableStreetAddress) (JR.lexicalField this 'f_ALL)) 0))
                    (progn
                    (cl-return-from jreturn t)))
                (if (and (and (not (jm_isEmpty_1 l_stringValidationUtil l_country)) (not (jm_isEmpty_1 l_stringValidationUtil (jm_getCountry_0 l_taxableStreetAddress)))) (= (JR.compareTo l_country (jm_getCountry_0 l_taxableStreetAddress)) 0))
                    (progn
                    (setf l_state (jm_getState_0 (JR.lexicalField this 'f_streetAddress)))
                    (if (not (null l_state))
                        (progn
                        (cl-return-from jreturn t))))))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (cl-return-from jreturn nil)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to validate" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "SimpleStateTaxModule" "TaxModuleInterface")


(JR.classPackage "SimpleStateTaxModule" "org.allbinary.business.user.commerce.money.tax.modules")

