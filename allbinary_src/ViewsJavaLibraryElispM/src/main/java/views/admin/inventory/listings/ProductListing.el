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
;;;; package views.admin.inventory.listings

(defclass ProductListing (JObject)
  ((f_logUtil :initform nil)
   (f_directory :initform nil)
   (f_basicItemData :initform nil)
   (f_storeFronts :initform nil)
   (f_staticPages :initform nil)
   (f_inventory :initform nil)
   (f_searchRequest :initform nil)
   (f_INVENTORY :initform nil)))

(JR.registerInterfaces (quote ProductListing) (quote (ProductListingInterface )))

    
(defun ProductListing.jnew_1 (l_searchRequest)
  (let ((this (make-instance 'ProductListing)))
    (ProductListing.jinit_1 this l_searchRequest)
    this))

(defun ProductListing.jinit_1 (this l_searchRequest)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_directory) (Directory.jm_getInstance_0))
    (setf (slot-value this 'f_basicItemData) (BasicItemData.jm_getInstance_0))
    
    
    
    
    (setf (slot-value this 'f_INVENTORY) ".InventoryView")
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_searchRequest) l_searchRequest)
        (setf (JR.lexicalField this 'f_storeFronts) (StoreFrontsEntity.jnew_0))
        (setf (JR.lexicalField this 'f_staticPages) (StaticPagesEntity.jnew_0))
        (setf (JR.lexicalField this 'f_inventory) (InventoryEntity.jnew_0))))
  this)

    
(unless (fboundp 'jm_getHashSet_1) (cl-defgeneric jm_getHashSet_1 (this p1)))
(cl-defmethod jm_getHashSet_1 ((this ProductListing) l_storeFront)
  (let (l_inventoryColumnUtil l_keywords l_subStoreVector l_size l_subStore l_substoreKeywords l_index l_uniqueTokens l_keywordHashSet)
    (cl-block jreturn
        (setf l_inventoryColumnUtil (InventoryColumnUtil.jm_getInstance_0))
        (setf l_keywords (jm_getColumnWhereLike_3 l_inventoryColumnUtil (JR.lexicalField this 'f_inventory) (jm_getCategoryPath_0 l_storeFront) (slot-value (JR.lexicalField this 'f_basicItemData) 'f_KEYWORDS)))
        (setf l_subStoreVector (jm_getSubStores_0 l_storeFront))
        (setf l_size (jm_size_0 l_subStoreVector))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_subStore (jm_get_1 l_subStoreVector l_index))
            (setf l_substoreKeywords (jm_getColumnWhereLike_3 l_inventoryColumnUtil (JR.lexicalField this 'f_inventory) (JR.concat (slot-value (AbPathData.jm_getInstance_0) 'f_SEPARATOR) l_subStore) (slot-value (JR.lexicalField this 'f_basicItemData) 'f_CATEGORY)))
            (jm_addAllList_1 l_keywords l_substoreKeywords))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (setf l_uniqueTokens (UniqueTokens.jnew_0))
        (setf l_keywordHashSet (jm_getWhithoutDashesAndSkipNumberOnlyTokens_1 l_uniqueTokens l_keywords))
        (cl-return-from jreturn l_keywordHashSet))))

    
(unless (fboundp 'jm_savePage_2) (cl-defgeneric jm_savePage_2 (this p1 p2)))
(cl-defmethod jm_savePage_2 ((this ProductListing) l_file l_data)
  (let (l_newFile l_idOutData)
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_STATICPAGEGENERATIONLOGGING))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Creating File: " l_file) this "generateAll()")))
        (setf l_newFile (AbFile.jm_createAbFile_1 l_file))
        (if (jm_exists_0 l_newFile)
            (progn
            (jm_delete_0 l_newFile)))
        (jm_createNewFile_0 l_newFile)
        (if (jm_exists_0 l_newFile)
            (progn
            (setf l_idOutData (jm_getInstanceForAbFile_1 (DataOutputStreamFactory.jm_getInstance_0) l_newFile))
            (jm_writeBytes_1 l_idOutData l_data)
            (jm_flush_0 l_idOutData)
            (jm_close_1 (StreamUtil.jm_getInstance_0) l_idOutData)
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_STATICPAGEGENERATIONLOGGING))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Wrote Total Bytes: " (JR.str (jm_length_0 l_newFile))) this "generateAll()"))))
            (progn
            (JR.throw (JR.newException "Exception" (JR.concat "Could Not Create: " l_file))))))))

    
(unless (fboundp 'jm_create_4) (cl-defgeneric jm_create_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_create_4 ((this ProductListing) l_keywordData l_keywordFilenameHashMap l_vector l_staticPath)
  (let (l_stringBuffer l_hashMap l_pageName l_searchParams l_abeClientInformation l_inventorySearchUtil l_productListingPages l_indexStr l_file l_index)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (setf l_hashMap (SpecialCharacterUtil.jm_getHashMap_0))
        (jm_put_2 l_hashMap (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
        (setf l_pageName (jm_all_1 (Replace.jnew_1 l_hashMap) l_keywordData))
        (setf l_searchParams (jm_getParams_0 (JR.lexicalField this 'f_searchRequest)))
        (jm_add_2 l_searchParams (slot-value (JR.lexicalField this 'f_basicItemData) 'f_KEYWORDS) l_keywordData)
        (jm_setStartPage_1 l_searchParams (slot-value (CommonPhoneStrings.jm_getInstance_0) 'f_ZERO))
        (jm_setParams_1 (JR.lexicalField this 'f_searchRequest) l_searchParams)
        (jm_setFileBaseName_1 (JR.lexicalField this 'f_searchRequest) l_pageName)
        (setf l_abeClientInformation (ServiceClientInformationInterfaceFactory.jm_getInstance_0))
        (setf l_inventorySearchUtil (InventorySearchUtil.jm_getInstance_0))
        (setf l_productListingPages (jm_search_3 l_inventorySearchUtil l_abeClientInformation (JR.lexicalField this 'f_searchRequest) l_vector))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (length l_productListingPages))
                (cl-block jcontinue
            (if (null (aref l_productListingPages l_index))
                (progn
                (cl-return-from jbreak)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_STATICPAGEGENERATIONLOGGING))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Saving Listing: " (JR.str l_index)) this "generateAll()")))
            (setf l_indexStr (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
            (if (> l_index 0)
                (progn
                (setf l_indexStr (jm_toString_0 l_index))))
            (jm_put_2 l_keywordFilenameHashMap l_keywordData (JR.concat l_pageName l_indexStr))
            (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
            (jm_append_1 l_stringBuffer (jm_toString_0 l_staticPath))
            (jm_append_1 l_stringBuffer l_pageName)
            (jm_append_1 l_stringBuffer l_indexStr)
            (jm_append_1 l_stringBuffer (slot-value (AbPathData.jm_getInstance_0) 'f_EXTENSION_SEP))
            (jm_append_1 l_stringBuffer (slot-value (InputOutputTypeData.jm_getInstance_0) 'f_DEFAULT))
            (setf l_file (jm_toString_0 l_stringBuffer))
            (if (not (jm_create_1 (JR.lexicalField this 'f_directory) l_staticPath))
                (progn
                (JR.throw (JR.newException "Exception" (JR.concat "Could Not Create Directory: " (JR.str l_staticPath))))))
            (jm_savePage_2 this l_file (aref l_productListingPages l_index)))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_addStaticPageInfoToDatabase_2) (cl-defgeneric jm_addStaticPageInfoToDatabase_2 (this p1 p2)))
(cl-defmethod jm_addStaticPageInfoToDatabase_2 ((this ProductListing) l_storeFront l_keywordFilenameHashMap)
  (let (l_keywordHashSet l_keywordArray l_size l_insertVector l_keywordData l_fileName l_index)
    (cl-block jreturn
        (setf l_keywordHashSet (jm_keySet_0 l_keywordFilenameHashMap))
        (setf l_keywordArray (jm_toArray_0 l_keywordHashSet))
        (setf l_size (length l_keywordArray))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_insertVector (BasicArrayListD.jnew_0))
            (setf l_keywordData (aref l_keywordArray l_index))
            (setf l_fileName (jm_get_1 l_keywordFilenameHashMap l_keywordData))
            (jm_add_1 l_insertVector (jm_getName_0 l_storeFront))
            (jm_add_1 l_insertVector l_keywordData)
            (jm_add_1 l_insertVector l_fileName)
            (jm_insert_1 (JR.lexicalField this 'f_staticPages) l_insertVector))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_generateAll_0) (cl-defgeneric jm_generateAll_0 (this)))
(cl-defmethod jm_generateAll_0 ((this ProductListing))
  (let (l_storeFront l_stringBuffer l_staticPath l_keywordHashSet l_keywordArray l_size l_keywordFilenameHashMap l_inventorySearchUtil l_vector l_keywordData l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_storeFront (jm_getStoreFront_0 (JR.lexicalField this 'f_searchRequest)))
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer (URLGLOBALS.jm_getWebappPath_0))
            (jm_append_1 l_stringBuffer (jm_getName_0 l_storeFront))
            (jm_append_1 l_stringBuffer (slot-value (AbPathData.jm_getInstance_0) 'f_SEPARATOR))
            (jm_append_1 l_stringBuffer (jm_getStaticPath_0 l_storeFront))
            (setf l_staticPath (AbPath.jnew_2 (jm_toString_0 l_stringBuffer) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_STATICPAGEGENERATIONLOGGING))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Store Static Pages Path: " (JR.str l_staticPath)) this "generateAll()")))
            (setf l_keywordHashSet (jm_getHashSet_1 this l_storeFront))
            (setf l_keywordArray (jm_toArray_0 l_keywordHashSet))
            (setf l_size (length l_keywordArray))
            (setf l_keywordFilenameHashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
            (if (= l_size 0)
                (progn
                (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
                (jm_append_1 l_stringBuffer "Products For ")
                (jm_append_1 l_stringBuffer (jm_getName_0 l_storeFront))
                (jm_append_1 l_stringBuffer " Store Not Found")
                (cl-return-from jreturn (jm_toString_0 l_stringBuffer))))
            (setf l_inventorySearchUtil (InventorySearchUtil.jm_getInstance_0))
            (setf l_vector (jm_getBasicItemIdColumn_1 l_inventorySearchUtil (JR.lexicalField this 'f_searchRequest)))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_keywordData (aref l_keywordArray l_index))
                (if (> (length l_keywordData) 1)
                    (progn
                    (jm_create_4 this l_keywordData l_keywordFilenameHashMap l_vector l_staticPath))))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (jm_addStaticPageInfoToDatabase_2 this l_storeFront l_keywordFilenameHashMap)
            (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
            (jm_append_1 l_stringBuffer "Static Files Generated Successfully For ")
            (jm_append_1 l_stringBuffer (jm_getName_0 l_storeFront))
            (jm_append_1 l_stringBuffer " it used packages ")
            (jm_append_1 l_stringBuffer (jm_getPackageLocation_0 l_storeFront))
            (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_INVENTORY))
            (cl-return-from jreturn (jm_toString_0 l_stringBuffer))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_generateAll_1) (cl-defgeneric jm_generateAll_1 (this p1)))
(cl-defmethod jm_generateAll_1 ((this ProductListing) l_storeName)
  (let (l_stringBuffer l_storeFrontVector l_size l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (if (not (null l_storeName))
                (progn
                (if (/= (JR.compareTo l_storeName (GLOBALS2.jstatic_GENERATEALLSTORES)) 0)
                    (progn
                    (jm_setStoreFront_1 (JR.lexicalField this 'f_searchRequest) (jm_getStoreFrontInterface_1 (JR.lexicalField this 'f_storeFronts) l_storeName))
                    (jm_append_1 l_stringBuffer (jm_generateAll_0 this))
                    (jm_append_1 l_stringBuffer "<br />"))
                    (progn
                    (setf l_storeFrontVector (jm_getStoreFrontNames_0 (JR.lexicalField this 'f_storeFronts)))
                    (setf l_size (jm_size_0 l_storeFrontVector))
                    (progn
                        (setf l_index 0)
                        (cl-block jbreak (while (< l_index l_size)
                            (cl-block jcontinue
                        (setf l_storeName (jm_get_1 l_storeFrontVector l_index))
                        (jm_setStoreFront_1 (JR.lexicalField this 'f_searchRequest) (jm_getStoreFrontInterface_1 (JR.lexicalField this 'f_storeFronts) l_storeName))
                        (jm_append_1 l_stringBuffer (jm_generateAll_0 this))
                        (jm_append_1 l_stringBuffer "<br />"))
                            (setf l_index (JR.i32 (+ l_index 1)))))))))
                (progn
                (cl-return-from jreturn "Generation Failed No Store Specified<br/>")))
            (jm_append_1 l_stringBuffer "All Static Pages Generated<br/>")
            (cl-return-from jreturn (jm_toString_0 l_stringBuffer))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "ProductListing" "ProductListingInterface")


(JR.classPackage "ProductListing" "views.admin.inventory.listings")

