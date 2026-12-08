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
;;;; package org.allbinary.logic.communication.http.request

(defclass NameSpaceRequestParam (JObject)
  ((f_logUtil :initform nil)
   (f_nameSpaceVector :initform nil)
   (f_nameSpacePropertiesHashMap :initform nil)
   (f_value :initform nil)))

    
(defun NameSpaceRequestParam.jnew_2 (l_nameSpace l_value)
  (let ((this (make-instance 'NameSpaceRequestParam)))
    (NameSpaceRequestParam.jinit_2 this l_nameSpace l_value)
    this))

(defun NameSpaceRequestParam.jinit_2 (this l_nameSpace l_value)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
  (let (l_beginIndex l_packages l_sepTokenizer l_nameSpaceWithPropertiesVector l_nameSpaceAndPropertiesTokenizer l_packageIndex l_list l_index l_size l_nameSpaceWithProperties l_nameSpaceAndPropertiesVector l_packageName l_properties l_packagePropertiesHashMap)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_nameSpaceVector) (BasicArrayListD.jnew_0))
        (setf (JR.lexicalField this 'f_nameSpacePropertiesHashMap) (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (setf (JR.lexicalField this 'f_value) l_value)
        (setf l_beginIndex (JR.indexOf l_nameSpace (NameSpaceRequestParamData.jstatic_NAME)))
        (if (< l_beginIndex 0)
            (progn
            (JR.throw (JR.newException "Exception" "Not a NameSpaceRequest"))))
        (setf l_packages (JR.substring l_nameSpace (JR.i32 (+ (JR.i32 (+ l_beginIndex (jm_length_0 (NameSpaceRequestParamData.jstatic_NAME)))) (jm_length_0 (NameSpaceRequestParamData.jstatic_SEP))))))
        (setf l_sepTokenizer (Tokenizer.jnew_1 (NameSpaceRequestParamData.jstatic_SEP)))
        (setf l_nameSpaceWithPropertiesVector (jm_getTokensFromString_2 l_sepTokenizer l_packages (BasicArrayListD.jnew_0)))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_HTTPREQUEST))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.unescape "\\nSep Tokens: ") (jm_toString_0 l_nameSpaceWithPropertiesVector)) this "NameSpaceRequestParam()")))
        (setf l_nameSpaceAndPropertiesTokenizer (Tokenizer.jnew_1 (NameSpaceRequestParamData.jstatic_PROPERTIES)))
        (setf l_packageIndex 0)
        (setf l_list (BasicArrayListD.jnew_0))
        (setf l_index 0)
        (setf l_size (jm_size_0 l_nameSpaceWithPropertiesVector))
        (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_nameSpaceWithProperties (jm_get_1 l_nameSpaceWithPropertiesVector (prog1 l_index (setf l_index (JR.i32 (+ l_index 1))))))
            (jm_clear_0 l_list)
            (setf l_nameSpaceAndPropertiesVector (jm_getTokensFromString_2 l_nameSpaceAndPropertiesTokenizer l_nameSpaceWithProperties l_list))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_HTTPREQUEST))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.unescape "\\nPackageName and PackageName Properties Tokens: ") (jm_toString_0 l_nameSpaceAndPropertiesVector)) this "NameSpaceRequestParam()")))
            (if (> (jm_size_0 l_nameSpaceAndPropertiesVector) 0)
                (progn
                (setf l_packageName (jm_get_1 l_nameSpaceAndPropertiesVector 0))
                (if (null l_packageName)
                    (progn
                    (JR.throw (JR.newException "Exception" "Package Name Is Null"))))
                (jm_add_1 (JR.lexicalField this 'f_nameSpaceVector) l_packageName)
                (if (> (jm_size_0 l_nameSpaceAndPropertiesVector) 1)
                    (progn
                    (setf l_properties (jm_get_1 l_nameSpaceAndPropertiesVector 1))
                    (setf l_packagePropertiesHashMap (jm_generatePackagePropertiesHashMap_1 this l_properties))
                    (jm_put_2 (JR.lexicalField this 'f_nameSpacePropertiesHashMap) (JR.str l_packageIndex) l_packagePropertiesHashMap)))
                (setf l_packageIndex (JR.i32 (+ l_packageIndex 1))))))))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_HTTPREQUEST))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "NameSpace: " (jm_toString_0 (JR.lexicalField this 'f_nameSpaceVector))) this "NameSpaceRequestParam()")))))
  this)

    
(unless (fboundp 'jm_getPackages_0) (cl-defgeneric jm_getPackages_0 (this)))
(cl-defmethod jm_getPackages_0 ((this NameSpaceRequestParam))
  (let ()
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_HTTPREQUEST))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "NameSpace: " (jm_toString_0 (JR.lexicalField this 'f_nameSpaceVector))) this "getPackages()")))
        (cl-return-from jreturn (JR.lexicalField this 'f_nameSpaceVector)))))

    
(unless (fboundp 'jm_getPackageProperties_1) (cl-defgeneric jm_getPackageProperties_1 (this p1)))
(cl-defmethod jm_getPackageProperties_1 ((this NameSpaceRequestParam) l_packageIndex)
  (let (l_packagePropertiesHashMap)
    (cl-block jreturn
        (setf l_packagePropertiesHashMap (jm_get_1 (JR.lexicalField this 'f_nameSpacePropertiesHashMap) (JR.str l_packageIndex)))
        (if (null l_packagePropertiesHashMap)
            (progn
            (setf l_packagePropertiesHashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_HTTPREQUEST))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Package Properties: " (jm_toString_0 l_packagePropertiesHashMap)) this "getPackagesProperties()")))
        (cl-return-from jreturn l_packagePropertiesHashMap))))

    
(unless (fboundp 'jm_getValue_0) (cl-defgeneric jm_getValue_0 (this)))
(cl-defmethod jm_getValue_0 ((this NameSpaceRequestParam))
  (let ()
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_HTTPREQUEST))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.unescape "\\nValue: ") (JR.lexicalField this 'f_value)) this "getValue()")))
        (cl-return-from jreturn (JR.lexicalField this 'f_value)))))

    
(unless (fboundp 'jm_generatePackagePropertiesHashMap_1) (cl-defgeneric jm_generatePackagePropertiesHashMap_1 (this p1)))
(cl-defmethod jm_generatePackagePropertiesHashMap_1 ((this NameSpaceRequestParam) l_properties)
  (let (l_propertiesTokenizer l_packagePropertiesHashMap l_propertyVector l_list l_propertyTokenizer l_index l_size l_property l_propertyNameValueVector l_index2 l_propertyName l_propertyValue)
    (cl-block jreturn
        (setf l_propertiesTokenizer (Tokenizer.jnew_1 (NameSpaceRequestParamData.jstatic_PROPERTIESSEPARATOR)))
        (setf l_packagePropertiesHashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (setf l_propertyVector (jm_getTokensFromString_2 l_propertiesTokenizer l_properties (BasicArrayListD.jnew_0)))
        (setf l_list (BasicArrayListD.jnew_0))
        (setf l_propertyTokenizer (Tokenizer.jnew_1 (slot-value (HtmlNameMathData.jm_getInstance_0) 'f_EQUALS)))
        (setf l_index 0)
        (setf l_size (jm_size_0 l_propertyVector))
        (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_property (jm_get_1 l_propertyVector l_index))
            (jm_clear_0 l_list)
            (setf l_propertyNameValueVector (jm_getTokensFromString_2 l_propertyTokenizer l_property l_list))
            (setf l_index2 0)
            (cl-block jbreak (while (< l_index2 (jm_size_0 l_propertyNameValueVector))
                    (cl-block jcontinue
                (setf l_propertyName (jm_get_1 l_propertyNameValueVector (prog1 l_index2 (setf l_index2 (JR.i32 (+ l_index2 1))))))
                (if (> (jm_size_0 l_propertyNameValueVector) 1)
                    (progn
                    (setf l_propertyValue (jm_get_1 l_propertyNameValueVector (prog1 l_index2 (setf l_index2 (JR.i32 (+ l_index2 1))))))
                    (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_HTTPREQUEST))
                        (progn
                        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat (JR.concat (JR.unescape "\\nProperty Name: ") l_propertyName) (JR.unescape "\\nProperty Value: ")) l_propertyValue) this "generatePackagePropertiesHashMap()")))
                    (jm_put_2 l_packagePropertiesHashMap l_propertyName l_propertyValue))
                    (progn
                    (jm_put_2 l_packagePropertiesHashMap l_propertyName (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))))))))))
        (cl-return-from jreturn l_packagePropertiesHashMap))))


(JR.classPackage "NameSpaceRequestParam" "org.allbinary.logic.communication.http.request")

