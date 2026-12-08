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
;;;; package org.allbinary.logic.control.search

(defclass SearchParams (JObject)
  ((f_columnsAndSearchValues :initform nil)
   (f_order :initform nil)
   (f_sortBy :initform nil)
   (f_listLength :initform nil)
   (f_startPage :initform nil)
   (f_endPage :initform nil)))

    
(defun SearchParams.jnew_1 (l_request)
  (let ((this (make-instance 'SearchParams)))
    (SearchParams.jinit_1 this l_request)
    this))

(defun SearchParams.jinit_1 (this l_request)
    
    
    
    
    
    
  (let (l_page l_index l_columnName l_columnValue)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_columnsAndSearchValues) (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_setLength_1 this (jm_getParameter_1 l_request (SearchData.jstatic_LENGTH)))
        (jm_setOrder_1 this (jm_getParameter_1 l_request (SearchData.jstatic_ORDER)))
        (setf l_page (jm_getParameter_1 l_request (SearchData.jstatic_PAGE)))
        (jm_setStartPage_1 this l_page)
        (jm_setEndPage_1 this l_page)
        (jm_setSortBy_1 this (jm_getParameter_1 l_request (SearchData.jstatic_SORTBY)))
        (setf l_index 0)
        (setf l_columnName (jm_getParameter_1 l_request (JR.concat (SearchData.jstatic_COLUMNNAME) "[0]")))
        (setf l_columnValue (jm_getParameter_1 l_request (JR.concat (SearchData.jstatic_COLUMNVALUE) "[0]")))
        (cl-block jbreak (while (not (null l_columnName))
                (cl-block jcontinue
            (jm_add_2 this l_columnName l_columnValue)
            (setf l_index (JR.i32 (+ l_index 1)))
            (setf l_columnName (jm_getParameter_1 l_request (JR.concat (JR.concat (JR.concat (SearchData.jstatic_COLUMNNAME) "[") (JR.str l_index)) "]")))
            (setf l_columnValue (jm_getParameter_1 l_request (JR.concat (JR.concat (JR.concat (SearchData.jstatic_COLUMNVALUE) "[") (JR.str l_index)) "]"))))))))
  this)

    
(unless (fboundp 'jm_add_2) (cl-defgeneric jm_add_2 (this p1 p2)))
(cl-defmethod jm_add_2 ((this SearchParams) l_column l_value)
  (let ()
    (cl-block jreturn
        (jm_put_2 (JR.lexicalField this 'f_columnsAndSearchValues) l_column l_value))))

    
(unless (fboundp 'jm_setOrder_1) (cl-defgeneric jm_setOrder_1 (this p1)))
(cl-defmethod jm_setOrder_1 ((this SearchParams) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_order) l_value))))

    
(unless (fboundp 'jm_setSortBy_1) (cl-defgeneric jm_setSortBy_1 (this p1)))
(cl-defmethod jm_setSortBy_1 ((this SearchParams) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_sortBy) l_value))))

    
(unless (fboundp 'jm_setLength_1) (cl-defgeneric jm_setLength_1 (this p1)))
(cl-defmethod jm_setLength_1 ((this SearchParams) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_listLength) l_value))))

    
(unless (fboundp 'jm_setStartPage_1) (cl-defgeneric jm_setStartPage_1 (this p1)))
(cl-defmethod jm_setStartPage_1 ((this SearchParams) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_startPage) l_value))))

    
(unless (fboundp 'jm_setEndPage_1) (cl-defgeneric jm_setEndPage_1 (this p1)))
(cl-defmethod jm_setEndPage_1 ((this SearchParams) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_endPage) l_value))))

    
(unless (fboundp 'jm_get_0) (cl-defgeneric jm_get_0 (this)))
(cl-defmethod jm_get_0 ((this SearchParams))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_columnsAndSearchValues)))))

    
(unless (fboundp 'jm_getOrder_0) (cl-defgeneric jm_getOrder_0 (this)))
(cl-defmethod jm_getOrder_0 ((this SearchParams))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_order)))))

    
(unless (fboundp 'jm_getSortBy_0) (cl-defgeneric jm_getSortBy_0 (this)))
(cl-defmethod jm_getSortBy_0 ((this SearchParams))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_sortBy)))))

    
(unless (fboundp 'jm_getLength_0) (cl-defgeneric jm_getLength_0 (this)))
(cl-defmethod jm_getLength_0 ((this SearchParams))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_listLength)))))

    
(unless (fboundp 'jm_getLengthInt_0) (cl-defgeneric jm_getLengthInt_0 (this)))
(cl-defmethod jm_getLengthInt_0 ((this SearchParams))
  (let ()
    (cl-block jreturn
        (if (not (null (JR.lexicalField this 'f_listLength)))
            (progn
            (cl-return-from jreturn (JR.lexicalField this 'f_listLength)))
            (progn
            (cl-return-from jreturn 0))))))

    
(unless (fboundp 'jm_getStartPage_0) (cl-defgeneric jm_getStartPage_0 (this)))
(cl-defmethod jm_getStartPage_0 ((this SearchParams))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_startPage)))))

    
(unless (fboundp 'jm_getEndPage_0) (cl-defgeneric jm_getEndPage_0 (this)))
(cl-defmethod jm_getEndPage_0 ((this SearchParams))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_endPage)))))

    
(unless (fboundp 'jm_getStartPageInt_0) (cl-defgeneric jm_getStartPageInt_0 (this)))
(cl-defmethod jm_getStartPageInt_0 ((this SearchParams))
  (let ()
    (cl-block jreturn
        (if (not (null (JR.lexicalField this 'f_startPage)))
            (progn
            (cl-return-from jreturn (JR.lexicalField this 'f_startPage)))
            (progn
            (cl-return-from jreturn 0))))))

    
(unless (fboundp 'jm_getEndPageInt_0) (cl-defgeneric jm_getEndPageInt_0 (this)))
(cl-defmethod jm_getEndPageInt_0 ((this SearchParams))
  (let ()
    (cl-block jreturn
        (if (not (null (JR.lexicalField this 'f_endPage)))
            (progn
            (cl-return-from jreturn (JR.lexicalField this 'f_endPage)))
            (progn
            (cl-return-from jreturn 0))))))

    
(unless (fboundp 'jm_getParamsNode_1) (cl-defgeneric jm_getParamsNode_1 (this p1)))
(cl-defmethod jm_getParamsNode_1 ((this SearchParams) l_document)
  (let (l_paramsNode)
    (cl-block jreturn
        (setf l_paramsNode (ModDomHelper.jm_createNameValueNodes_3 l_document (SearchData.jstatic_PARAMS) (SearchData.jstatic_PARAMS)))
        (jm_appendChild_1 l_paramsNode (jm_getFieldsNode_1 this l_document))
        (jm_appendChild_1 l_paramsNode (jm_getOrderNode_1 this l_document))
        (jm_appendChild_1 l_paramsNode (jm_getSortByNode_1 this l_document))
        (jm_appendChild_1 l_paramsNode (jm_getLengthNode_1 this l_document))
        (cl-return-from jreturn l_paramsNode))))

    
(unless (fboundp 'jm_getFieldsNode_1) (cl-defgeneric jm_getFieldsNode_1 (this p1)))
(cl-defmethod jm_getFieldsNode_1 ((this SearchParams) l_document)
  (let (l_fieldsNode l_set l_searchValueArray l_size l_key l_searchValue l_index)
    (cl-block jreturn
        (setf l_fieldsNode (ModDomHelper.jm_createNameValueNodes_3 l_document (SearchData.jstatic_FIELDS) (jm_toString_0 (jm_size_0 (JR.lexicalField this 'f_columnsAndSearchValues)))))
        (setf l_set (jm_keySet_0 (JR.lexicalField this 'f_columnsAndSearchValues)))
        (setf l_searchValueArray (jm_toArray_0 l_set))
        (setf l_size (length l_searchValueArray))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_key (aref l_searchValueArray l_index))
            (setf l_searchValue (jm_get_1 (JR.lexicalField this 'f_columnsAndSearchValues) l_key))
            (jm_appendChild_1 l_fieldsNode (ModDomHelper.jm_createNameValueNodes_4 l_document (SearchData.jstatic_FIELD) l_key (ToDomHelper.jm_convertNull_1 l_searchValue))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_fieldsNode))))

    
(unless (fboundp 'jm_getOrderNode_1) (cl-defgeneric jm_getOrderNode_1 (this p1)))
(cl-defmethod jm_getOrderNode_1 ((this SearchParams) l_document)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ModDomHelper.jm_createNameValueNodes_3 l_document (SearchData.jstatic_ORDER) (ToDomHelper.jm_convertNull_1 (jm_getOrder_0 this)))))))

    
(unless (fboundp 'jm_getSortByNode_1) (cl-defgeneric jm_getSortByNode_1 (this p1)))
(cl-defmethod jm_getSortByNode_1 ((this SearchParams) l_document)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ModDomHelper.jm_createNameValueNodes_3 l_document (SearchData.jstatic_SORTBY) (ToDomHelper.jm_convertNull_1 (jm_getSortBy_0 this)))))))

    
(unless (fboundp 'jm_getLengthNode_1) (cl-defgeneric jm_getLengthNode_1 (this p1)))
(cl-defmethod jm_getLengthNode_1 ((this SearchParams) l_document)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ModDomHelper.jm_createNameValueNodes_3 l_document (SearchData.jstatic_LENGTH) (ToDomHelper.jm_convertNull_1 (jm_getLength_0 this)))))))


(JR.classPackage "SearchParams" "org.allbinary.logic.control.search")

