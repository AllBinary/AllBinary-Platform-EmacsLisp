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
;;;; package bundle.input.automation

(defclass ServiceReferenceMap (JObject)
  ((f_serviceReference :initform nil)))

(JR.registerInterfaces (quote ServiceReferenceMap) (quote (Map )))

    
(defun ServiceReferenceMap.jnew_1 (l_serviceReference)
  (let ((this (make-instance 'ServiceReferenceMap)))
    (ServiceReferenceMap.jinit_1 this l_serviceReference)
    this))

(defun ServiceReferenceMap.jinit_1 (this l_serviceReference)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_serviceReference) l_serviceReference)))
  this)

    
(unless (fboundp 'jm_size_0) (cl-defgeneric jm_size_0 (this)))
(cl-defmethod jm_size_0 ((this ServiceReferenceMap))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (- 1))))))

    
(unless (fboundp 'jm_isEmpty_0) (cl-defgeneric jm_isEmpty_0 (this)))
(cl-defmethod jm_isEmpty_0 ((this ServiceReferenceMap))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_containsKey_1) (cl-defgeneric jm_containsKey_1 (this p1)))
(cl-defmethod jm_containsKey_1 ((this ServiceReferenceMap) l_key)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_containsValue_1) (cl-defgeneric jm_containsValue_1 (this p1)))
(cl-defmethod jm_containsValue_1 ((this ServiceReferenceMap) l_value)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_get_1) (cl-defgeneric jm_get_1 (this p1)))
(cl-defmethod jm_get_1 ((this ServiceReferenceMap) l_key)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getProperty_1 (JR.lexicalField this 'f_serviceReference) l_key)))))

    
(unless (fboundp 'jm_put_2) (cl-defgeneric jm_put_2 (this p1 p2)))
(cl-defmethod jm_put_2 ((this ServiceReferenceMap) l_key l_value)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_remove_1) (cl-defgeneric jm_remove_1 (this p1)))
(cl-defmethod jm_remove_1 ((this ServiceReferenceMap) l_key)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_putAll_1) (cl-defgeneric jm_putAll_1 (this p1)))
(cl-defmethod jm_putAll_1 ((this ServiceReferenceMap) l_m)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_clear_0) (cl-defgeneric jm_clear_0 (this)))
(cl-defmethod jm_clear_0 ((this ServiceReferenceMap))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_keySet_0) (cl-defgeneric jm_keySet_0 (this)))
(cl-defmethod jm_keySet_0 ((this ServiceReferenceMap))
  (let (l_keyStringArray)
    (cl-block jreturn
        (setf l_keyStringArray (jm_getPropertyKeys_0 (JR.lexicalField this 'f_serviceReference)))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_values_0) (cl-defgeneric jm_values_0 (this)))
(cl-defmethod jm_values_0 ((this ServiceReferenceMap))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_entrySet_0) (cl-defgeneric jm_entrySet_0 (this)))
(cl-defmethod jm_entrySet_0 ((this ServiceReferenceMap))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(defun ServiceReferenceMap.jm_toString_1 (l_map)
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))
(JR.inheritStatics "ServiceReferenceMap" "Map")


(JR.classPackage "ServiceReferenceMap" "bundle.input.automation")

