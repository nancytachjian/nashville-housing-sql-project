
--Cleaning Data in SQL Queries

SELECT*
FROM PortfolioProject.dbo.[Nashville Housing Data for Data Cleaning]

---------------------------------------------------------------------------

--Standardize Date Format

SELECT SaleDate
FROM PortfolioProject.dbo.[Nashville Housing Data for Data Cleaning]

---------------------------------------------------------------------------

-- Populate Property Address Data


SELECT*
FROM PortfolioProject.dbo.[Nashville Housing Data for Data Cleaning]
Where PropertyAddress is null

SELECT a.ParcelID ,a.PropertyAddress, b.ParcelID, b.PropertyAddress,ISNULL (a.PropertyAddress,b.PropertyAddress)
FROM PortfolioProject.dbo.[Nashville Housing Data for Data Cleaning] a
JOIN PortfolioProject.dbo.[Nashville Housing Data for Data Cleaning] b
     on a.ParcelID =b.ParcelID
	 AND a.[UniqueID] <> b.[UniqueID]
Where a.PropertyAddress is Null


Update a
SET PropertyAddress = ISNULL (a.PropertyAddress,b.PropertyAddress)
FROM PortfolioProject.dbo.[Nashville Housing Data for Data Cleaning] a
JOIN PortfolioProject.dbo.[Nashville Housing Data for Data Cleaning] b
     on a.ParcelID =b.ParcelID
	 AND a.[UniqueID] <> b.[UniqueID]
Where a.PropertyAddress is Null

------------------------------------------------------------------------

--Breaking out Address into Individual Colums(Address ,City ,State)

SELECT PropertyAddress
FROM PortfolioProject.dbo.[Nashville Housing Data for Data Cleaning]
--Where a.PropertyAddress is Null
--order by ParcelID

SELECT
SUBSTRING (PropertyAddress,1 ,CHARINDEX (',',PropertyAddress)-1) as Address
,SUBSTRING (PropertyAddress ,CHARINDEX (',',PropertyAddress)+1,LEN (PropertyAddress)) as Address

FROM PortfolioProject.dbo.[Nashville Housing Data for Data Cleaning]


Update dbo.[Nashville Housing Data for Data Cleaning]
SET PropertySplitAddress =SUBSTRING (PropertyAddress,1 ,CHARINDEX (',',PropertyAddress)-1)



Update dbo.[Nashville Housing Data for Data Cleaning]
SET PropertySplitcity = SUBSTRING (PropertyAddress ,CHARINDEX (',',PropertyAddress)+1,LEN (PropertyAddress))

SELECT*
FROM PortfolioProject.dbo.[Nashville Housing Data for Data Cleaning]


SELECT OwnerAddress
FROM PortfolioProject.dbo.[Nashville Housing Data for Data Cleaning]

SELECT PARSENAME(REPLACE(OwnerAddress, ',', '.'), 3)
,PARSENAME(REPLACE(OwnerAddress, ',', '.'), 2)
,PARSENAME(REPLACE(OwnerAddress, ',', '.'), 1)
FROM PortfolioProject.dbo.[Nashville Housing Data for Data Cleaning]



Update dbo.[Nashville Housing Data for Data Cleaning]
SET OwnerSplitAddress =PARSENAME(REPLACE(OwnerAddress, ',', '.'), 3)



Update dbo.[Nashville Housing Data for Data Cleaning]
SET OwnerSplitcity = PARSENAME(REPLACE(OwnerAddress, ',', '.'), 2)



Update dbo.[Nashville Housing Data for Data Cleaning]
SET OwnerSplitState = PARSENAME(REPLACE(OwnerAddress, ',', '.'), 1)

SELECT*
FROM PortfolioProject.dbo.[Nashville Housing Data for Data Cleaning]


-------------------------------------------------------------------------------

--Change Y and N to Yes and No in "Sold as Vacant" field


SELECT Distinct(SoldAsVacant) , Count(SoldAsVacant)
FROM PortfolioProject.dbo.[Nashville Housing Data for Data Cleaning]
Group by SoldAsVacant
order by 2


SELECT SoldAsVacant,
   CASE WHEN SoldAsVacant = 1 THEN 'YES'
        WHEN SoldAsVacant = 0 THEN 'NO'
        ELSE CAST(SoldAsVacant AS varchar(10))
    END AS SoldAsVacantText
FROM PortfolioProject.dbo.[Nashville Housing Data for Data Cleaning];

-----------------------------------------------------------------------

--Remove Duplicats

WITH RowNumCTE AS(
SELECT 
    *,
    ROW_NUMBER() OVER (
        PARTITION BY ParcelID,
                     PropertyAddress,
                     SalePrice,
                     SaleDate,
                     LegalReference
        ORDER BY UniqueID
    ) AS row_num
FROM PortfolioProject.dbo.[Nashville Housing Data for Data Cleaning]
--order by ParcelID
)
SELECT*
FROM RowNumCTE
WHERE row_num > 1
--order by PropertyAddress


 --------------------------------------------------------------------------
 
 --Delete Unused Colums

SELECT*
FROM PortfolioProject.dbo.[Nashville Housing Data for Data Cleaning];

ALTER TABLE PortfolioProject.dbo.[Nashville Housing Data for Data Cleaning]
DROP COLUMN OwnerAddress, TaxDistrict,PropertyAddress

ALTER TABLE PortfolioProject.dbo.[Nashville Housing Data for Data Cleaning]
DROP COLUMN SaleDate










